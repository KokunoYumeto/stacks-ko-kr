param([ValidateRange(3,6)][int]$MaxPasses=5)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$edition=$PSScriptRoot
$src=Join-Path $edition 'src'
$out=Join-Path $edition 'build'
$receiptPath=Join-Path $edition 'BUILD_EXECUTION.json'
if(Test-Path -LiteralPath $receiptPath){throw 'Existing build attempt preserved; inspect its receipt before any successor.'}
$assembly=Get-Content -LiteralPath (Join-Path $edition 'ASSEMBLY.json') -Raw|ConvertFrom-Json
$capture=Join-Path $edition 'tools\CapturedTeXTree.cs'
Add-Type -Path $capture
$receipt=[ordered]@{status='NOT_STARTED';started_utc=[DateTime]::UtcNow.ToString('o');model='gpt-6-astra';effort='ultra';assembly_sha256=(Get-FileHash -LiteralPath (Join-Path $edition 'ASSEMBLY.json')).Hash;mutex='Global\InterlanguageTeXSlotV1';mutex_acquired=$false;mutex_abandoned=$false;passes=@()}
$mutex=[Threading.Mutex]::new($false,'Global\InterlanguageTeXSlotV1')
$held=$false;$tree=$null;$saved=@{}
function Save-Receipt { [IO.File]::WriteAllText($receiptPath,($receipt|ConvertTo-Json -Depth 12)+"`n",[Text.UTF8Encoding]::new($false)) }
function Verify-Sources {
 foreach($entry in $assembly.source_files){
  $path=Join-Path $edition $entry.path
  if((Get-Item -LiteralPath $path).Length -ne $entry.bytes -or (Get-FileHash -LiteralPath $path).Hash -ne $entry.sha256){throw ('Source drift: '+$entry.path)}
 }
}
function Run-Pass([string]$name,[string]$engine,[string]$arguments,[string]$cwd){
 $script:tree=[CapturedTeXTree20260909]::new($engine,$arguments,$cwd,(Join-Path $out ($name+'.stdout.txt')),(Join-Path $out ($name+'.stderr.txt')))
 $phase=[ordered]@{name=$name;pid=$tree.Id;started_utc=[DateTime]::UtcNow.ToString('o')}
 $receipt.status='BUILD_RUNNING';$receipt.active_phase=$name;Save-Receipt
 Write-Output ('START '+$name)
 $watch=[Diagnostics.Stopwatch]::StartNew()
 try {
  while(-not $tree.WaitForExit(15000)){
   Write-Output ('RUNNING '+$name+' '+[int]$watch.Elapsed.TotalSeconds+'s')
   if($watch.Elapsed.TotalSeconds -gt 1800){throw 'Captured TeX pass exceeded 30-minute bound.'}
  }
  $phase.exit_code=$tree.ExitCode
 } finally {$tree.Dispose();$script:tree=$null}
 $phase.finished_utc=[DateTime]::UtcNow.ToString('o');$receipt.passes+=,$phase;Save-Receipt
 if($phase.exit_code -ne 0){throw ($name+' returned '+$phase.exit_code)}
 Write-Output ('DONE '+$name)
}
try {
 Verify-Sources
 try {$held=$mutex.WaitOne(500)}catch [Threading.AbandonedMutexException]{$held=$true;$receipt.mutex_abandoned=$true}
 $receipt.mutex_acquired=$held
 if(-not $held){$receipt.status='TEX_SLOT_UNAVAILABLE_CONTINUE_NON_TEX_WORK'}else{
  New-Item -ItemType Directory -Path $out -Force|Out-Null
  $settings=@{SOURCE_DATE_EPOCH='1791417600';FORCE_SOURCE_DATE='1';TZ='UTC';TEXINPUTS=($src+';');BIBINPUTS=($src+';')}
  foreach($key in $settings.Keys){$saved[$key]=[Environment]::GetEnvironmentVariable($key,'Process');[Environment]::SetEnvironmentVariable($key,$settings[$key],'Process')}
  $xe=(Get-Command xelatex -CommandType Application).Source
  $bib=(Get-Command bibtex -CommandType Application).Source
  $arguments='-interaction=nonstopmode -halt-on-error -file-line-error -recorder -no-shell-escape -jobname=stacks-ko-kr-116 -output-directory="'+$out+'" reader.tex'
  $prior=@{};$converged=$false
  for($pass=1;$pass -le $MaxPasses;$pass++){
   Run-Pass ('xelatex-'+$pass) $xe $arguments $src
   Verify-Sources
   $log=Get-Content -LiteralPath (Join-Path $out 'stacks-ko-kr-116.log') -Raw
   if($log -match '(?m)^! (?=[A-Za-z])|Undefined control sequence|Emergency stop|Missing character:'){throw 'Fatal or missing-character diagnostic.'}
   if($pass -eq 1){Run-Pass 'bibtex' $bib 'stacks-ko-kr-116' $out;continue}
   $current=@{}
   foreach($ext in @('pdf','aux','out','toc','bbl')){$current[$ext]=(Get-FileHash -LiteralPath (Join-Path $out ('stacks-ko-kr-116.'+$ext))).Hash}
   $equal=$prior.Count -gt 0
   foreach($key in $current.Keys){if($current[$key] -ne $prior[$key]){$equal=$false}}
   $rerun=$log -match 'Rerun to get|Label\(s\) may have changed|Please \(re\)run|There were undefined|Citation .* undefined|Reference .* undefined|multiply defined'
   $receipt.stable_pdf_and_auxiliary_bytes=$equal;$receipt.rerun_or_reference_warning=$rerun;Save-Receipt
   if($equal -and -not $rerun){$converged=$true;break}
   $prior=$current
  }
  if(-not $converged){throw 'No exact byte/reference convergence within bounded passes.'}
  $receipt.final_hashes=$current
  $receipt.pdf_bytes=(Get-Item -LiteralPath (Join-Path $out 'stacks-ko-kr-116.pdf')).Length
  $receipt.log_sha256=(Get-FileHash -LiteralPath (Join-Path $out 'stacks-ko-kr-116.log')).Hash
  $receipt.overfull_hbox=[regex]::Matches($log,'Overfull \\hbox').Count
  $receipt.overfull_vbox=[regex]::Matches($log,'Overfull \\vbox').Count
  $receipt.status='CONVERGED_BUILD_COMPLETE_PDF_QA_PENDING'
 }
}catch{$receipt.status='BUILD_FAILED_REPAIR_REQUIRED';$receipt.error=$_.Exception.Message;Write-Output ('FAILED '+$receipt.error)}finally{
 if($null -ne $tree){$tree.Dispose()}
 foreach($key in $saved.Keys){[Environment]::SetEnvironmentVariable($key,$saved[$key],'Process')}
 if($held){$mutex.ReleaseMutex()};$mutex.Dispose()
 $receipt.finished_utc=[DateTime]::UtcNow.ToString('o');Save-Receipt
}
Write-Output ('FINAL '+$receipt.status)
if($receipt.status -eq 'BUILD_FAILED_REPAIR_REQUIRED'){exit 1}
