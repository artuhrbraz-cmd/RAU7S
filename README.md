# RAU7S — Game Development Toolkit

Repositório central para reunir dependências e ferramentas open-source usadas no desenvolvimento do novo projeto.

## Componentes

- [JoltPhysics](https://github.com/jrouwe/JoltPhysics) — submódulo Git; commit de referência fixado na árvore inicial.
- [Terrain3D](https://github.com/TokisanGames/Terrain3D) — submódulo Git; commit de referência fixado na árvore inicial.
- [Effekseer](https://github.com/effekseer/Effekseer) — submódulo Git; commit de referência fixado na árvore inicial.
- [godot_voxel](https://github.com/Zylann/godot_voxel) — submódulo Git; commit de referência fixado na árvore inicial.
- [recastnavigation](https://github.com/recastnavigation/recastnavigation) — submódulo Git; commit de referência fixado na árvore inicial.
- [material-maker](https://github.com/RodZill4/material-maker) — submódulo Git; commit de referência fixado na árvore inicial.
- [ozz-animation](https://github.com/guillaumeblanc/ozz-animation) — submódulo Git; commit de referência fixado na árvore inicial.
- [meshoptimizer](https://github.com/zeux/meshoptimizer) — submódulo Git; commit de referência fixado na árvore inicial.
- [FastNoiseLite](https://github.com/Auburn/FastNoiseLite) — submódulo Git; commit de referência fixado na árvore inicial.
- [bgfx](https://github.com/bkaradzic/bgfx) — submódulo Git; commit de referência fixado na árvore inicial.

## Como clonar com os componentes

```bash
git clone --recurse-submodules https://github.com/artuhrbraz-cmd/RAU7S.git
```

Se já clonou sem submódulos:

```bash
git submodule update --init --recursive
```

## Observações

- Cada pasta é um submódulo que aponta para o repositório original; o código-fonte continua mantido no projeto upstream.
- Os commits de referência ficam fixados até que os submódulos sejam atualizados.
- Antes de redistribuir ou integrar componentes ao jogo, confira o arquivo de licença e os avisos de terceiros de cada projeto.
