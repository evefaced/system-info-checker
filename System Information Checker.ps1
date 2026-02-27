# welcoming message
Write-Host "Hello World! This script will display some information about your computer." -f green

# variables
$os = Get-CimInstance Win32_OperatingSystem

$uptime = (Get-Date) - $os.LastBootUpTime

$cpu = Get-CimInstance Win32_Processor

$ramBytes = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
$ramGB = [math]::Round($ramBytes / 1GB, 1)

$disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"


# environment info (including uptime)
Write-Host "Username:" $env:USERNAME
Write-Host "Computername" $env:COMPUTERNAME
Write-Host "This PC has been running for" $uptime.Minutes "minutes."

# os info
Write-Host "Operating system:" $($os.Caption)
Write-Host "OS version:" $($os.Version)

# cpu info
Write-Host "Processor:" $($cpu.Name)
Write-Host "Number of cores:" $($cpu.NumberOfCores)

# ram info
Write-Host "Your computer has $ramGB GB of RAM."

# disk info
    foreach ($disk in $disks){
       $sizeGB = [math]::Round($disk.Size / 1GB, 1)
       $freeGB = [math]::Round($disk.FreeSpace / 1GB, 1)
    Write-Host "Drive $($disk.DeviceID) has a total of $sizeGB GB of #capacity."
    Write-Host "It has $freeGB GB of free space left."
    } 

Pause