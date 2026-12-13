param([Parameter(Mandatory = $true)][string]$Executable)

$ErrorActionPreference = 'Stop'
$path = (Resolve-Path -LiteralPath $Executable).ProviderPath
$bytes = [IO.File]::ReadAllBytes($path)

function Assert-Range([int64]$Offset, [int64]$Length, [string]$What) {
    if ($Offset -lt 0 -or $Length -lt 0 -or $Offset + $Length -gt $bytes.Length) {
        throw "$path is truncated while reading $What."
    }
}

function Get-UInt16([int64]$Offset) {
    Assert-Range $Offset 2 'a 16-bit PE field'
    return [BitConverter]::ToUInt16($bytes, [int]$Offset)
}

function Get-UInt32([int64]$Offset) {
    Assert-Range $Offset 4 'a 32-bit PE field'
    return [BitConverter]::ToUInt32($bytes, [int]$Offset)
}

function Get-UInt64([int64]$Offset) {
    Assert-Range $Offset 8 'a 64-bit PE field'
    return [BitConverter]::ToUInt64($bytes, [int]$Offset)
}

if ($bytes.Length -lt 0x40 -or $bytes[0] -ne 0x4d -or $bytes[1] -ne 0x5a) {
    throw "$path is not a Windows PE executable."
}

$peOffset = [int64][BitConverter]::ToInt32($bytes, 0x3c)
Assert-Range $peOffset 24 'the PE header'
if ($bytes[$peOffset] -ne 0x50 -or $bytes[$peOffset + 1] -ne 0x45 -or
    $bytes[$peOffset + 2] -ne 0 -or $bytes[$peOffset + 3] -ne 0) {
    throw "$path does not contain a PE signature."
}

$coffOffset = $peOffset + 4
$sectionCount = Get-UInt16 ($coffOffset + 2)
$optionalHeaderSize = Get-UInt16 ($coffOffset + 16)
$optionalOffset = $coffOffset + 20
Assert-Range $optionalOffset $optionalHeaderSize 'the PE optional header'

$magic = Get-UInt16 $optionalOffset
if ($magic -eq 0x20b) {
    # PE32+
    $imageBase = Get-UInt64 ($optionalOffset + 24)
    $directoryCountOffset = $optionalOffset + 108
    $directoriesOffset = $optionalOffset + 112
} elseif ($magic -eq 0x10b) {
    # PE32
    $imageBase = [uint64](Get-UInt32 ($optionalOffset + 28))
    $directoryCountOffset = $optionalOffset + 92
    $directoriesOffset = $optionalOffset + 96
} else {
    throw "$path has an unsupported PE optional-header magic: 0x$($magic.ToString('x'))."
}

if ($directoriesOffset + 8 -gt $optionalOffset + $optionalHeaderSize) {
    throw "$path has no PE data directories."
}
$directoryCount = Get-UInt32 $directoryCountOffset

$sections = New-Object System.Collections.ArrayList
$sectionOffset = $optionalOffset + $optionalHeaderSize
for ($i = 0; $i -lt $sectionCount; $i++) {
    $offset = $sectionOffset + (40 * $i)
    Assert-Range $offset 40 'a PE section header'
    $virtualSize = Get-UInt32 ($offset + 8)
    $rawSize = Get-UInt32 ($offset + 16)
    [void]$sections.Add(@{
        VirtualAddress = [int64](Get-UInt32 ($offset + 12))
        VirtualSize = [int64][Math]::Max($virtualSize, $rawSize)
        RawSize = [int64]$rawSize
        RawOffset = [int64](Get-UInt32 ($offset + 20))
    })
}

function Convert-RvaToOffset([int64]$Rva, [string]$What) {
    foreach ($section in $sections) {
        $start = $section.VirtualAddress
        $end = $start + $section.VirtualSize
        if ($Rva -ge $start -and $Rva -lt $end) {
            $withinSection = $Rva - $start
            if ($withinSection -ge $section.RawSize) {
                throw "$path maps $What into a PE section with no file data."
            }
            return $section.RawOffset + $withinSection
        }
    }

    # Data in the headers is mapped at its file offset.
    if ($Rva -ge 0 -and $Rva -lt $bytes.Length) {
        return $Rva
    }
    throw "$path maps $What outside the executable."
}

function Get-CString([int64]$Offset) {
    Assert-Range $Offset 1 'an imported DLL name'
    $end = $Offset
    while ($end -lt $bytes.Length -and $bytes[$end] -ne 0) {
        $end++
        if ($end - $Offset -gt 512) {
            throw "$path contains an imported DLL name that is too long."
        }
    }
    if ($end -ge $bytes.Length) {
        throw "$path contains an unterminated imported DLL name."
    }
    return [Text.Encoding]::ASCII.GetString($bytes, [int]$Offset, [int]($end - $Offset))
}

function Get-DataDirectory([int]$Index) {
    if ($Index -ge $directoryCount) {
        return @{ Rva = [int64]0; Size = [int64]0 }
    }
    $offset = $directoriesOffset + (8 * $Index)
    if ($offset + 8 -gt $optionalOffset + $optionalHeaderSize) {
        return @{ Rva = [int64]0; Size = [int64]0 }
    }
    return @{
        Rva = [int64](Get-UInt32 $offset)
        Size = [int64](Get-UInt32 ($offset + 4))
    }
}

function Test-AllZero([int64]$Offset, [int]$Length) {
    Assert-Range $Offset $Length 'an import descriptor'
    for ($i = 0; $i -lt $Length; $i++) {
        if ($bytes[$Offset + $i] -ne 0) {
            return $false
        }
    }
    return $true
}

$imports = New-Object System.Collections.Generic.List[string]

# IMAGE_DIRECTORY_ENTRY_IMPORT
$importDirectory = Get-DataDirectory 1
if ($importDirectory.Rva -ne 0) {
    $descriptorOffset = Convert-RvaToOffset $importDirectory.Rva 'the import directory'
    for ($i = 0; $i -lt 1024; $i++) {
        $offset = $descriptorOffset + (20 * $i)
        if (Test-AllZero $offset 20) {
            break
        }
        $nameRva = [int64](Get-UInt32 ($offset + 12))
        $imports.Add((Get-CString (Convert-RvaToOffset $nameRva 'an imported DLL name')))
        if ($i -eq 1023) {
            throw "$path contains too many import descriptors."
        }
    }
}

# IMAGE_DIRECTORY_ENTRY_DELAY_IMPORT. A delay-loaded VC runtime would still
# break the feature that first loads it on a clean Windows installation.
$delayImportDirectory = Get-DataDirectory 13
if ($delayImportDirectory.Rva -ne 0) {
    $descriptorOffset = Convert-RvaToOffset $delayImportDirectory.Rva 'the delay-import directory'
    for ($i = 0; $i -lt 1024; $i++) {
        $offset = $descriptorOffset + (32 * $i)
        if (Test-AllZero $offset 32) {
            break
        }
        $attributes = Get-UInt32 $offset
        $nameAddress = [uint64](Get-UInt32 ($offset + 4))
        if (($attributes -band 1) -eq 0) {
            # Older delay-load descriptors store a virtual address, not an RVA.
            if ($nameAddress -lt $imageBase) {
                throw "$path contains an invalid delay-import name address."
            }
            $nameAddress -= $imageBase
        }
        $imports.Add((Get-CString (Convert-RvaToOffset ([int64]$nameAddress) 'a delay-imported DLL name')))
        if ($i -eq 1023) {
            throw "$path contains too many delay-import descriptors."
        }
    }
}

if ($imports.Count -eq 0) {
    throw "$path has no imported DLLs to verify."
}

$runtimePattern = '^(VCRUNTIME140(_1)?|MSVCP140.*|CONCRT140|VCOMP140)\.dll$'
$runtimeImports = @($imports | Where-Object { $_ -match $runtimePattern } | Sort-Object -Unique)
if ($runtimeImports.Count -gt 0) {
    throw "$path imports the Visual C++ runtime ($($runtimeImports -join ', ')). Build Windows releases with +crt-static so GitCraft launches without a separately installed redistributable."
}

Write-Output "Verified $path imports no Visual C++ runtime DLLs (checked $($imports.Count) imported DLLs)."
