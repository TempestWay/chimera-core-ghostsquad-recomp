# Ghost Squad Recompiled para Chimera

Core experimental do [Ghost Squad Recompiled](https://github.com/KG2G/ghostsquad-recomp) para o [Chimera](https://github.com/ToolAssisted-run/chimera).  
Não ofereço suporte nem me responsabilizo pelo uso do código.

## Novo projeto

1. Coloque `ghostsquad-recomp.chimeraCore` na pasta `cores` do Chimera de 12/12/2026 (414da0c9) para Windows x64.
2. Em **New Project**, escolha Ghost Squad e selecione `ghostsqu.zip` e `gdx-0012a.chd`. A revisão sem o “a” é incompatível.
3. Antes de criar o projeto, ajuste resolução, proporção, antialiasing, HUD, cores, miras, arma visível, dificuldade, idioma e cheats. Escolha **Custom** em dificuldade para configurar inimigos e vida separadamente. Para usar uma imagem de mira, selecione **Custom** no estilo e adicione a imagem no campo do jogador.

O core usa OpenGL e inicia em 640 × 480 com Free Play ativo. A versão arcade funciona offline com até dois jogadores locais. Os modos que dependem do disco de Wii ficam de fora. Cada cartão IC ativado começa vazio e fica nos estados do projeto, sem arquivo compartilhado entre projetos.

## Controles

| Jogador 1 | Ação |
|---|---|
| Mouse | Mirar |
| Botão esquerdo | Atirar |
| Botão direito | Recarregar |
| Botão central | Ação |
| Espaço | Mudar modo de tiro |
| 1 | Start |
| 5 | Ficha |

Configure os controles de P2, Turbo e Fast Forward no Chimera.

## Compilação e teste

O GitHub Actions gera o artefato `ghostsquad-recomp`. Mantenha este repositório privado, pois `generated` contém código derivado do executável do jogo. O ZIP, o CHD e o XBE não são enviados ao GitHub.

Para testar, extraia o core em `build`, coloque os dois arquivos do jogo em `build/roms` e execute `python standalone/test.py 3000 300`. Em seguida, execute `python standalone/states.py 2225` para comparar os quadros após restaurar estados.
