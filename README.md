# Mage Defense

Mage Defense é um jogo de defesa por ondas desenvolvido em Godot, com GDScript. Este guia explica como abrir o projeto no editor e exportar uma versão executável para Windows.

## Requisitos

- Windows 10 ou posterior para seguir os passos deste guia e executar o jogo exportado.
- Godot Engine **4.6.x**, versão padrão para GDScript. O projeto declara compatibilidade com Godot 4.6 em `project.godot`.
- Templates de exportação correspondentes à mesma versão da Godot instalada.

Baixe a versão 4.6 no [arquivo oficial de versões da Godot](https://godotengine.org/download/archive/4.6-stable/). Consulte também a documentação oficial sobre [exportação de projetos](https://docs.godotengine.org/en/4.6/tutorials/export/exporting_projects.html) e [exportação para Windows](https://docs.godotengine.org/en/4.6/tutorials/export/exporting_for_windows.html).

## Abrir o projeto

1. Baixe ou clone este repositório e extraia os arquivos, se necessário.
2. Inicie a Godot 4.6.x.
3. No Gerenciador de Projetos, escolha **Importar** (*Import*), navegue até a pasta deste projeto e selecione `project.godot`.
4. Abra o projeto e aguarde a Godot importar e preparar os recursos na primeira execução.
5. Pressione **F5** ou clique em **Executar Projeto** para iniciar o jogo. O projeto usa a cena principal configurada em `project.godot`.

Abra a pasta que contém `project.godot`; não selecione apenas uma cena ou uma subpasta como `scenes`.

## Preparar a exportação

1. No editor, abra **Editor > Gerenciar Templates de Exportação** (*Editor > Manage Export Templates*).
2. Instale os templates da mesma versão 4.6.x que está usando. Se a Godot informar que eles estão ausentes, volte a esta janela para instalá-los antes de exportar.
3. Abra **Projeto > Exportar...** (*Project > Export...*).
4. Selecione a predefinição existente **Mage_defense_jogavel**. Ela está configurada para **Windows Desktop**, arquitetura **x86_64**, e grava a saída em `jogavel/Mage Defense.exe`.

## Criar o executável

1. Com a predefinição **Mage_defense_jogavel** selecionada, clique em **Exportar Projeto** (*Export Project*).
2. Mantenha o caminho `jogavel/Mage Defense.exe` ou escolha outro local e nome para o arquivo.
3. Para uma versão de distribuição, deixe a opção de depuração desmarcada, se ela aparecer.
4. Clique em **Salvar/Exportar** e aguarde a conclusão.

A predefinição atual não incorpora os recursos dentro do executável. A exportação gera um arquivo `.pck` separado ao lado do `.exe`. Para executar ou distribuir o jogo, mantenha os dois juntos:

```text
jogavel/
├── Mage Defense.exe
└── Mage Defense.pck
```

A predefinição também pode gerar `Mage Defense.console.exe`, uma variante com console para depuração. Para iniciar o jogo normalmente, use `Mage Defense.exe`. Para compartilhar o build, compacte a pasta `jogavel` com o `.exe` e o `.pck`.

## Exportar pelo terminal (opcional)

Com a Godot disponível no `PATH`, abra o terminal na pasta raiz do projeto e execute:

```powershell
godot --path . --export-release "Mage_defense_jogavel" "jogavel/Mage Defense.exe"
```

O comando usa a predefinição salva em `export_presets.cfg`. Se `godot` não for reconhecido, use o caminho completo do executável da Godot 4.6.x.

## Problemas comuns

- **A Godot informa que falta um template:** instale os templates de exportação da mesma versão do editor e tente exportar novamente.
- **O jogo não abre ou informa que não encontrou os dados do projeto:** confirme que `Mage Defense.pck` está na mesma pasta de `Mage Defense.exe` e que os nomes-base dos dois arquivos correspondem.
- **A exportação não encontra uma predefinição:** confirme que abriu a pasta raiz correta, onde estão `project.godot` e `export_presets.cfg`.
- **Quero gerar para outro sistema operacional:** a predefinição existente gera apenas Windows x86_64. Crie uma predefinição específica para a plataforma desejada e instale os templates correspondentes.
