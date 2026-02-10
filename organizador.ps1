$map = @{
    ".png" = "Imagens"
    ".jpg" = "Imagens"
    ".jpeg" = "Imagens"
    ".docx" = "Documentos"
    ".xlsx" = "Planilhas"
    ".pdf" = "PDFs"
    ".mp3" = "Musicas"
    ".mp4" = "Videos"
    ".txt" = "Textos"
    ".zip" = "Arquivos Comprimidos"
    ".exe" = "Executáveis"
    ".blend" = "Blender"
    ".fbx" = "Modelos 3D"
    ".obj" = "Modelos 3D"
    ".cpp" = "Código Fonte"
    ".py" = "Código Fonte"
    ".js" = "Código Fonte"
    ".html" = "Código Fonte"
    ".css" = "Código Fonte"
}
$directory = "C:\seu\diretorio\aqui" # Substitua pelo caminho do diretório que deseja organizar
function Organize-Files {
    $ext=$_.Extension.ToLower()
    if ($map.ContainsKey($ext)) {
        $folderPath = Join-Path $directory $map[$ext]
        if (-not (Test-Path $folderPath)) {
            New-Item -ItemType Directory -Path $folderPath | Out-Null
        }
        Move-Item $_.FullName -Destination $folderPath
    }
}
function recursiveOrganize {
Get-ChildItem $directory |
     ForEach-Object {
        if (-not $_.PSIsContainer) {
        Organize-Files $_
     }
     else {
        $subDir = $_.FullName
        Get-ChildItem $subDir | ForEach-Object {
            if (-not $_.PSIsContainer) {
                Organize-Files $_
            }
        }
     }
}
}
recursiveOrganize