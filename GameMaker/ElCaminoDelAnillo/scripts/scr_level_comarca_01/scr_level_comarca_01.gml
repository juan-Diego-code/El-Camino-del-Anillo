/// Datos de la zona tutorial de La Comarca. Las medidas de terreno usan bloques de 32 px.
function level_comarca_01() {
    return {
        room: "rm_comarca_01",
        size: [3840, 768],
        theme: theme_comarca(),
        terrain: {
            // Segmentos [columna inicial, columna final exclusiva, fila de superficie].
            ground: [
                [0, 12, 20], [12, 15, 19], [15, 18, 18], [18, 21, 17],
                [21, 24, 18], [24, 27, 19], [27, 36, 20],
                [36, 40, 19], [40, 44, 18], [44, 48, 19], [48, 56, 20],
                [56, 64, 20], [64, 68, 19], [68, 72, 18], [72, 76, 17],
                [76, 80, 16], [80, 84, 17], [84, 88, 18], [88, 92, 19],
                [92, 100, 20], [100, 104, 19], [104, 108, 18], [108, 112, 17],
                [112, 116, 18], [116, 120, 19]
            ],
            platforms: [
                // Aprendizaje inicial: escalón sólido y plataforma, con salto de 64 px.
                [224, 576, 2, 2], [320, 512, 3, 1],
                [480, 576, 2, 2], [576, 512, 4, 1],
                // Ruta alta opcional que cruza sobre el Árbol de la Fiesta.
                [1664, 576, 2, 2], [1760, 512, 3, 1],
                [1888, 448, 3, 1], [2016, 384, 3, 1],
                [2144, 320, 3, 1], [2272, 320, 3, 1],
                [2400, 384, 3, 1], [2528, 416, 3, 1],
                // Últimas plataformas antes de la salida.
                [3104, 576, 2, 2], [3200, 512, 3, 1],
                [3360, 512, 3, 1], [3488, 448, 3, 1]
            ]
        },
        // Los sprites se colocan por su origen; se sugieren orígenes centrados abajo.
        decor: [
            ["spr_decor_comarca_round_door", 704, 576, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_house", 608, 544, "Deco_Back", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_house_large", 1408, 608, "Deco_Back", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_party_tree", 2208, 576, "Deco_Back", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_sign", 1536, 640, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_fence", 960, 640, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_lantern", 768, 608, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_lantern", 992, 640, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_bush", 1088, 640, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_bush", 2880, 608, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_flower", 1152, 608, "Deco_Front", {xscale: 1, yscale: 1}],
            ["spr_decor_comarca_flower", 2944, 640, "Deco_Front", {xscale: 1, yscale: 1}]
        ],
        spawns: [
            {name: "inicio", x: 96, y: 636},
            {name: "entrada_izquierda", x: 64, y: 636}
        ],
        exits: [
            {x: 3776, y: 448, width: 64, height: 160, destination: "rm_comarca_02", spawn: "entrada_izquierda"}
        ]
    };
}
