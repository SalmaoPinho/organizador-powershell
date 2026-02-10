# 📁 Organizador de Arquivos PowerShell

Um script PowerShell simples e eficiente para organizar automaticamente seus arquivos em pastas categorizadas por tipo de extensão.

## 🎯 Funcionalidades

- **Organização Automática**: Move arquivos para pastas específicas baseado em suas extensões
- **Suporte Recursivo**: Organiza arquivos em subdiretórios também
- **Criação Automática de Pastas**: Cria as pastas de destino automaticamente se não existirem
- **Múltiplas Categorias**: Suporta diversos tipos de arquivos

## 📂 Categorias Suportadas

O script organiza arquivos nas seguintes categorias:

| Categoria | Extensões |
|-----------|-----------|
| **Imagens** | `.png`, `.jpg`, `.jpeg` |
| **Documentos** | `.docx` |
| **Planilhas** | `.xlsx` |
| **PDFs** | `.pdf` |
| **Músicas** | `.mp3` |
| **Vídeos** | `.mp4` |
| **Textos** | `.txt` |
| **Arquivos Comprimidos** | `.zip` |
| **Executáveis** | `.exe` |
| **Blender** | `.blend` |
| **Modelos 3D** | `.fbx`, `.obj` |
| **Código Fonte** | `.cpp`, `.py`, `.js`, `.html`, `.css` |

## 🚀 Como Usar

### 1. Configuração

Edite o arquivo `organizador.ps1` e altere a linha 22 para o diretório que deseja organizar:

```powershell
$directory = "C:\seu\diretorio\aqui"
```

### 2. Execução

Abra o PowerShell e execute:

```powershell
.\organizador.ps1
```

### 3. Resultado

O script irá:
- Criar pastas para cada categoria (se não existirem)
- Mover todos os arquivos para suas respectivas pastas
- Processar arquivos em subdiretórios também

## ⚙️ Personalização

Você pode adicionar novas extensões ou categorias editando o mapa `$map` no início do script:

```powershell
$map = @{
    ".sua_extensao" = "Nome da Pasta"
    # Adicione mais extensões aqui
}
```

## 📋 Requisitos

- Windows PowerShell 5.1 ou superior
- PowerShell Core 7+ (opcional)

## ⚠️ Avisos

- **Backup**: Recomenda-se fazer backup dos arquivos antes de executar o script
- **Permissões**: Certifique-se de ter permissões de escrita no diretório alvo
- **Teste**: Teste primeiro em um diretório de exemplo antes de usar em arquivos importantes

## 📝 Exemplo de Uso

**Antes:**
```
C:\Downloads\
├── foto.jpg
├── documento.docx
├── musica.mp3
└── video.mp4
```

**Depois:**
```
C:\Downloads\
├── Imagens\
│   └── foto.jpg
├── Documentos\
│   └── documento.docx
├── Musicas\
│   └── musica.mp3
└── Videos\
    └── video.mp4
```

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:
- Adicionar novas extensões
- Melhorar a lógica de organização
- Reportar bugs
- Sugerir novas funcionalidades

## 📄 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).

## 👤 Autor

**SalmaoPinho**

---

⭐ Se este projeto foi útil para você, considere dar uma estrela!
