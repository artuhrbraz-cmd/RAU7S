# RAU7S — 3D Action Prototype

Primeira base funcional do jogo RAU7S, criada em Godot 4.

## Plataforma
- PC: teclado e mouse.
- Android: botões virtuais e arraste na tela para controlar a câmera.
- Renderizador: Godot Compatibility, escolhido para ampliar a compatibilidade mobile.

## Executar
1. Instale o Godot 4.3 ou superior.
2. Clone ou baixe este repositório.
3. Importe a pasta raiz pelo Project Manager do Godot.
4. Abra `scenes/main.tscn` e pressione F6, ou execute o projeto com F6/F5.

## Controles
- WASD ou setas: movimentar.
- Shift: correr.
- Espaço: pular.
- E ou clique esquerdo: ataque.
- Mouse: câmera.
- Android: botões na tela e arraste para girar a câmera.

## Estado da primeira versão
- Cenário 3D procedural com rochas e pilares.
- Iluminação direcional, céu e pós-processamento básico.
- Personagem com física, movimento, salto e câmera em terceira pessoa.
- Cinco inimigos com perseguição e dano por ataque.
- Interface de status e controles mobile.

## Bibliotecas do repositório
Os submódulos existentes foram preservados. A integração nativa de Jolt, Terrain3D, Effekseer, godot_voxel, Recast, Material Maker, ozz-animation, meshoptimizer, FastNoiseLite e bgfx será feita por etapas. Algumas dessas bibliotecas são C/C++ ou ferramentas independentes e não funcionam como plugins GDScript simplesmente por estarem clonadas. Esta primeira build usa os recursos internos do Godot para garantir uma base executável antes das integrações nativas.

## Observação sobre publicação web
Este é um projeto Godot nativo. GitHub Pages não executa o projeto desktop/Android diretamente. Para jogar no navegador será necessário gerar uma exportação Web do Godot e publicar os arquivos exportados.
