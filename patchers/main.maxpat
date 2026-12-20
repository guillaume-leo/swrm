{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 995.0, 85.0, 890.0, 396.0 ],
        "showontab": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 109.0, 895.0, 37.0, 22.0 ],
                    "text": "s test"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 336.0, 871.0, 92.0, 22.0 ],
                    "text": "route n_cohorts"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 336.0, 811.0, 34.0, 22.0 ],
                    "text": "r sim"
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 78.5, 720.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-130",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 612.4397590361446, 616.8674698795181, 83.0, 22.0 ],
                    "text": "s rules_matrix"
                }
            },
            {
                "box": {
                    "attr": "angle",
                    "id": "obj-166",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1227.710843373494, 696.289156626506, 119.0, 22.0 ],
                    "text_width": 55.0
                }
            },
            {
                "box": {
                    "attr": "blur_amount",
                    "id": "obj-167",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1198.7951807228917, 662.5542168674698, 153.5, 22.0 ],
                    "text_width": 109.0
                }
            },
            {
                "box": {
                    "attr": "center",
                    "id": "obj-168",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1257.831325301205, 730.0240963855422, 150.0, 22.0 ],
                    "text_width": 64.0
                }
            },
            {
                "box": {
                    "attr": "mode",
                    "id": "obj-169",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1287.9518072289156, 758.9397590361446, 150.0, 22.0 ],
                    "text_width": 50.0
                }
            },
            {
                "box": {
                    "attr": "slope",
                    "id": "obj-170",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1318.0722891566265, 789.0602409638554, 112.0, 22.0 ],
                    "text_width": 55.0
                }
            },
            {
                "box": {
                    "attr": "bypass",
                    "id": "obj-8",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1348.1927710843374, 819.1807228915662, 100.0, 22.0 ],
                    "text_width": 64.0
                }
            },
            {
                "box": {
                    "embedstate": [
                        [ "adapt", 1 ],
                        [ "bypass", 0 ],
                        [ "enable", 1 ]
                    ],
                    "filename": "jit.fx.cf.tiltshift.js",
                    "id": "obj-165",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "jit_gl_texture" ],
                    "patching_rect": [ 1222.8915662650602, 842.0722891566265, 80.0, 22.0 ],
                    "saved_object_attributes": {
                        "embed": 0,
                        "parameter_enable": 0
                    },
                    "text": "jit.fx.cf.tiltshift",
                    "textfile": {
                        "filename": "jit.fx.cf.tiltshift.js",
                        "flags": 0,
                        "embed": 0,
                        "autowatch": 1
                    }
                }
            },
            {
                "box": {
                    "bgcolor": [ 1.0, 0.0, 0.13333333333333333, 1.0 ],
                    "id": "obj-100",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 995.0, 111.0, 890.0, 370.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-75",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 688.0, 178.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 688.0, 146.0, 51.0, 22.0 ],
                                    "text": "r render"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-73",
                                    "maxclass": "jit.fpsgui",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 688.0, 206.0, 80.0, 36.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 886.7469879518072, 227.710843373494, 80.0, 36.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 18.0,
                                    "id": "obj-72",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 17.0, 209.0, 87.0, 28.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 209.0, 87.0, 28.0 ],
                                    "text": "FORCES",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 18.0,
                                    "id": "obj-71",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 17.0, 572.0, 87.0, 28.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 464.0, 87.0, 28.0 ],
                                    "text": "RULES",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-70",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 555.0, 692.0, 49.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 584.0, 49.0, 22.0 ],
                                    "text": "MORPH"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-69",
                                    "jsarguments": [ "rules_morph_8" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 1014.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 906.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_8"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-68",
                                    "jsarguments": [ "rules_morph_7" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 972.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 864.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_7"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-67",
                                    "jsarguments": [ "rules_morph_6" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 930.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 822.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_6"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-66",
                                    "jsarguments": [ "rules_morph_5" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 888.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 780.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_5"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-65",
                                    "jsarguments": [ "rules_morph_4" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 846.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 738.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_4"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-64",
                                    "jsarguments": [ "rules_morph_3" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 804.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 696.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_3"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-63",
                                    "jsarguments": [ "rules_morph_2" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 762.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 654.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_2"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-62",
                                    "jsarguments": [ "rules_morph_1" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 555.0, 720.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 555.0, 612.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_morph_1"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-61",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 303.0, 692.0, 41.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 584.0, 41.0, 22.0 ],
                                    "text": "SEED"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-60",
                                    "jsarguments": [ "rules_seed_8" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 1014.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 906.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_8"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-39",
                                    "jsarguments": [ "rules_seed_7" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 972.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 864.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_7"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-24",
                                    "jsarguments": [ "rules_seed_6" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 930.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 822.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_6"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-19",
                                    "jsarguments": [ "rules_seed_5" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 888.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 780.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_5"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-18",
                                    "jsarguments": [ "rules_seed_4" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 846.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 738.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_4"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-17",
                                    "jsarguments": [ "rules_seed_3" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 804.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 696.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_3"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-16",
                                    "jsarguments": [ "rules_seed_2" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 762.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 654.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_2"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-15",
                                    "jsarguments": [ "rules_seed_1" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 720.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 612.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_seed_1"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-59",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 1023.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 915.0, 26.0, 22.0 ],
                                    "text": "8"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-58",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 981.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 873.0, 26.0, 22.0 ],
                                    "text": "7"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-57",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 939.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 831.0, 26.0, 22.0 ],
                                    "text": "6"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-56",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 897.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 789.0, 26.0, 22.0 ],
                                    "text": "5"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-55",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 855.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 747.0, 26.0, 22.0 ],
                                    "text": "4"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-53",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 813.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 705.0, 26.0, 22.0 ],
                                    "text": "3"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-52",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 771.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 663.0, 26.0, 22.0 ],
                                    "text": "2"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-51",
                                    "jsarguments": [ "rules_deviation_8" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 1014.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 906.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_8"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-50",
                                    "jsarguments": [ "rules_deviation_7" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 972.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 864.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_7"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-49",
                                    "jsarguments": [ "rules_deviation_6" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 930.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 822.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_6"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-48",
                                    "jsarguments": [ "rules_deviation_5" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 888.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 780.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_5"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-47",
                                    "jsarguments": [ "rules_deviation_4" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 846.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 738.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_4"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-45",
                                    "jsarguments": [ "rules_deviation_3" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 804.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 696.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_3"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-44",
                                    "jsarguments": [ "rules_deviation_2" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 762.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 654.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_2"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-43",
                                    "jsarguments": [ "rules_deviation_1" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 720.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 612.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "rules_deviation_1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 486.0, 1345.0, 150.0, 20.0 ]
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_toggle.js",
                                    "id": "obj-37",
                                    "jsarguments": [ "enable_tf" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 541.0, 89.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 541.0, 89.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_toggle.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    }
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_toggle.js",
                                    "id": "obj-35",
                                    "jsarguments": [ "enable_global" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 541.0, 47.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 541.0, 47.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_toggle.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    }
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_select.js",
                                    "id": "obj-34",
                                    "jsarguments": [ "boundary_mode" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 591.0, 318.0, 150.0, 61.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 591.0, 318.0, 150.0, 61.0 ],
                                    "textfile": {
                                        "filename": "param_select.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "boundary_mode"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-33",
                                    "jsarguments": [ "drag_power" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 269.0, 334.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 269.0, 334.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "drag_power"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-32",
                                    "jsarguments": [ "strafe_power" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 269.0, 292.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 269.0, 292.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "strafe_power"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-31",
                                    "jsarguments": [ "lateral_force" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 334.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 334.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "lateral_force"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-30",
                                    "jsarguments": [ "axial_force" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 292.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 292.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "axial_force"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-29",
                                    "jsarguments": [ "global_force_mult" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 250.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 250.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "global_force_mult"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-28",
                                    "jsarguments": [ "sensor_distance" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 137.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 137.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "sensor_distance"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-27",
                                    "jsarguments": [ "sensor_angle" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 95.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 95.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "sensor_angle"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-26",
                                    "jsarguments": [ "sensor_gain" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 17.0, 53.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 53.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "sensor_gain"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-25",
                                    "jsarguments": [ "mutation" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 303.0, 615.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 518.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "mutation"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 833.0, 232.0, 56.0, 22.0 ],
                                    "restore": {
                                        "axial_force": [ 0 ],
                                        "boundary_mode": [ 1 ],
                                        "drag_power": [ 0 ],
                                        "global_force_mult": [ 0.26315789473684204 ],
                                        "lateral_force": [ 1.80937941325722 ],
                                        "mutation": [ 0.6092195092992111 ],
                                        "n_cohorts": [ 1 ],
                                        "rules_deviation_1": [ -1.056334132866445 ],
                                        "rules_deviation_2": [ 1.4399977648701086 ],
                                        "rules_deviation_3": [ -0.5146902827138045 ],
                                        "rules_deviation_4": [ 0 ],
                                        "rules_deviation_5": [ 0.07597760995708457 ],
                                        "rules_deviation_6": [ 0 ],
                                        "rules_deviation_7": [ 0 ],
                                        "rules_deviation_8": [ 0 ],
                                        "rules_morph_1": [ 0.4947156534252003 ],
                                        "rules_morph_2": [ 0.23923388225321798 ],
                                        "rules_morph_3": [ 2 ],
                                        "rules_morph_4": [ 3 ],
                                        "rules_morph_5": [ 4 ],
                                        "rules_morph_6": [ 5 ],
                                        "rules_morph_7": [ 6 ],
                                        "rules_morph_8": [ 7 ],
                                        "rules_seed_1": [ 325 ],
                                        "rules_seed_2": [ 23 ],
                                        "rules_seed_3": [ 17 ],
                                        "rules_seed_4": [ 17 ],
                                        "rules_seed_5": [ 17 ],
                                        "rules_seed_6": [ 39 ],
                                        "rules_seed_7": [ 17 ],
                                        "rules_seed_8": [ 17 ],
                                        "sensor_angle": [ 0.026300255127016753 ],
                                        "sensor_distance": [ 1 ],
                                        "sensor_gain": [ 6.309111947505283 ],
                                        "strafe_power": [ 4.445093390718241 ]
                                    },
                                    "restore_extra": {
                                        "axial_force": {
                                            "id": "obj-30"
                                        },
                                        "boundary_mode": {
                                            "id": "obj-34"
                                        },
                                        "drag_power": {
                                            "id": "obj-33"
                                        },
                                        "global_force_mult": {
                                            "id": "obj-29"
                                        },
                                        "lateral_force": {
                                            "id": "obj-31"
                                        },
                                        "mutation": {
                                            "id": "obj-25"
                                        },
                                        "n_cohorts": {
                                            "id": "obj-20"
                                        },
                                        "rules_deviation_1": {
                                            "id": "obj-43"
                                        },
                                        "rules_deviation_2": {
                                            "id": "obj-44"
                                        },
                                        "rules_deviation_3": {
                                            "id": "obj-45"
                                        },
                                        "rules_deviation_4": {
                                            "id": "obj-47"
                                        },
                                        "rules_deviation_5": {
                                            "id": "obj-48"
                                        },
                                        "rules_deviation_6": {
                                            "id": "obj-49"
                                        },
                                        "rules_deviation_7": {
                                            "id": "obj-50"
                                        },
                                        "rules_deviation_8": {
                                            "id": "obj-51"
                                        },
                                        "rules_morph_1": {
                                            "id": "obj-62"
                                        },
                                        "rules_morph_2": {
                                            "id": "obj-63"
                                        },
                                        "rules_morph_3": {
                                            "id": "obj-64"
                                        },
                                        "rules_morph_4": {
                                            "id": "obj-65"
                                        },
                                        "rules_morph_5": {
                                            "id": "obj-66"
                                        },
                                        "rules_morph_6": {
                                            "id": "obj-67"
                                        },
                                        "rules_morph_7": {
                                            "id": "obj-68"
                                        },
                                        "rules_morph_8": {
                                            "id": "obj-69"
                                        },
                                        "rules_seed_1": {
                                            "id": "obj-15"
                                        },
                                        "rules_seed_2": {
                                            "id": "obj-16"
                                        },
                                        "rules_seed_3": {
                                            "id": "obj-17"
                                        },
                                        "rules_seed_4": {
                                            "id": "obj-18"
                                        },
                                        "rules_seed_5": {
                                            "id": "obj-19"
                                        },
                                        "rules_seed_6": {
                                            "id": "obj-24"
                                        },
                                        "rules_seed_7": {
                                            "id": "obj-39"
                                        },
                                        "rules_seed_8": {
                                            "id": "obj-60"
                                        },
                                        "sensor_angle": {
                                            "id": "obj-27"
                                        },
                                        "sensor_distance": {
                                            "id": "obj-28"
                                        },
                                        "sensor_gain": {
                                            "id": "obj-26"
                                        },
                                        "strafe_power": {
                                            "id": "obj-32"
                                        }
                                    },
                                    "text": "autopattr",
                                    "varname": "u156001854"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "embed": 0,
                                    "filename": "param_slider.js",
                                    "id": "obj-20",
                                    "jsarguments": [ "n_cohorts" ],
                                    "maxclass": "v8ui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 51.0, 615.0, 250.0, 40.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 51.0, 518.0, 250.0, 40.0 ],
                                    "textfile": {
                                        "filename": "param_slider.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    },
                                    "varname": "n_cohorts"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1007.0, 47.0, 313.0, 20.0 ],
                                    "text": "v8ui @filename param_toggle @border 0 @jsarguments ",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1008.0, 91.0, 311.0, 20.0 ],
                                    "text": "v8ui @filename param_select @border 0 @jsarguments ",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-54",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1008.0, 69.0, 309.0, 20.0 ],
                                    "text": "v8ui @filename param_slider @border 0 @jsarguments ",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 18.0,
                                    "id": "obj-46",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 17.0, 18.0, 87.0, 28.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 17.0, 18.0, 87.0, 28.0 ],
                                    "text": "SENSORS",
                                    "textcolor": [ 0.34901960784313724, 0.34901960784313724, 0.34901960784313724, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "depthbuffer": 1,
                                    "doublebuffer": 1,
                                    "fsaa": 0,
                                    "id": "obj-41",
                                    "maxclass": "jit.pwindow",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "jit_matrix", "" ],
                                    "patching_rect": [ 1002.0, 329.0, 209.0, 174.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 807.0, 612.0, 402.0, 334.0 ],
                                    "pwinoutlettype": 0,
                                    "stereo": 0,
                                    "sync": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1002.0, 295.0, 81.0, 22.0 ],
                                    "text": "r rules_matrix"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-38",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 729.0, 26.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 20.0, 621.0, 26.0, 22.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontname": "Fira Mono",
                                    "fontsize": 13.0,
                                    "id": "obj-36",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 51.0, 692.0, 81.0, 22.0 ],
                                    "presentation": 1,
                                    "presentation_rect": [ 303.0, 584.0, 81.0, 22.0 ],
                                    "text": "DEVIATION"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 833.0, 108.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-21",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 934.0, 153.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 833.0, 150.0, 52.0, 22.0 ],
                                    "text": "store $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "interp": {
                                        "boundary_mode": [ 2, 0.5 ],
                                        "n_cohorts": [ 2, 0.9 ]
                                    },
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 833.0, 204.0, 73.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "client_rect": [ 1, 65, 959, 997 ],
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0,
                                        "storage_rect": [ 583, 69, 1034, 197 ]
                                    },
                                    "text": "pattrstorage",
                                    "varname": "u160000400"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 1008.0, 129.0, 139.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 0,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict params params.json"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-75", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-40", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-73", 0 ],
                                    "source": [ "obj-75", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ],
                        "bgcolor": [ 0.7215686274509804, 0.7215686274509804, 0.7215686274509804, 1.0 ],
                        "stripecolor": [ 0.6666666666666666, 0.6666666666666666, 0.6666666666666666, 1.0 ],
                        "editing_bgcolor": [ 0.796078431372549, 0.792156862745098, 0.792156862745098, 1.0 ]
                    },
                    "patching_rect": [ 649.789156626506, 571.0843373493976, 59.0, 22.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.796078431372549, 0.792156862745098, 0.792156862745098, 1.0 ],
                        "locked_bgcolor": [ 0.7215686274509804, 0.7215686274509804, 0.7215686274509804, 1.0 ],
                        "stripecolor": [ 0.6666666666666666, 0.6666666666666666, 0.6666666666666666, 1.0 ]
                    },
                    "text": "p params",
                    "varname": "params"
                }
            },
            {
                "box": {
                    "bgcolor": [ 1.0, 0.0, 0.13333333333333333, 1.0 ],
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 594.367469879518, 571.0843373493976, 35.0, 22.0 ],
                    "text": "rules"
                }
            },
            {
                "box": {
                    "id": "obj-96",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 14.0, 721.0, 51.0, 22.0 ],
                    "text": "r render"
                }
            },
            {
                "box": {
                    "id": "obj-94",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 4,
                    "outlettype": [ "int", "", "", "int" ],
                    "patching_rect": [ 14.0, 749.0, 61.0, 22.0 ],
                    "text": "counter"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "obj-17",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 14.0, 785.0, 153.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 14.0, 811.0, 56.0, 22.0 ],
                    "text": "frame $1"
                }
            },
            {
                "box": {
                    "depthbuffer": 1,
                    "doublebuffer": 1,
                    "fsaa": 0,
                    "id": "obj-52",
                    "maxclass": "jit.pwindow",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 594.367469879518, 731.3253012048193, 349.0, 132.0 ],
                    "pwinoutlettype": 1,
                    "stereo": 0,
                    "sync": 1
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 594.367469879518, 671.0843373493976, 498.0, 22.0 ],
                    "text": "jit.gl.texture @name cohort_rules @type float16 @rectangle 0 @wrap repeat @filter nearest"
                }
            },
            {
                "box": {
                    "id": "obj-75",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 173.0, 647.0, 95.0, 22.0 ],
                    "text": "n_of_cohorts $1"
                }
            },
            {
                "box": {
                    "id": "obj-74",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 67.0, 647.0, 100.0, 22.0 ],
                    "text": "particle_count $1"
                }
            },
            {
                "box": {
                    "id": "obj-67",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 173.0, 698.0, 90.0, 22.0 ],
                    "text": "prepend param"
                }
            },
            {
                "box": {
                    "id": "obj-66",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 67.0, 618.0, 91.0, 22.0 ],
                    "text": "r particle_count"
                }
            },
            {
                "box": {
                    "id": "obj-65",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 69.0, 120.0, 93.0, 22.0 ],
                    "text": "s particle_count"
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 69.0, 67.0, 41.0, 22.0 ],
                    "text": "pow 2"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 233.0, 811.0, 51.0, 22.0 ],
                    "text": "r aspect"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 1409.6385542168675, 638.4578313253012, 392.0, 22.0 ],
                    "text": "jit.gl.texture @name trail_tex @type float16 @rectangle 0 @wrap repeat"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 107.0, 235.0, 51.0, 22.0 ],
                    "text": "r aspect"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1222.8915662650602, 540.867469879518, 39.0, 22.0 ],
                    "text": "$1 $2"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1409.6385542168675, 409.54216867469876, 39.0, 22.0 ],
                    "text": "$1 $3"
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patching_rect": [ 1439.7590361445784, 558.9397590361446, 70.0, 22.0 ],
                    "text": "jit.gl.texture"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_texture", "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "jit.gen",
                        "rect": [ 34.0, 77.0, 1564.0, 921.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 112.0, 28.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 743.0, 98.0, 28.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "code": "// Physarum trail map, port of the original GLSL canvas pass\n// in1 = agent deposits (brush), hot inlet, only R and G are used\n// in2 = previous trail map (feedback), cold inlet\n\nParam persistence(0.95);  // trail_persistence, clamped to 0..0.999\nParam diffusion(0.5);     // trail_diffusion, clamped to 0.001..1\nParam brush_gain(1.0);    // boosts deposits to compensate for small (1 - P)\nParam clear_trail(0);     // set to 1 for one frame to reset\n\npx = 1.0 / dim;\ndx = vec(px.x, 0);\ndy = vec(0, px.y);\n\n// Slider scaling, same as the original\nd = clamp(diffusion, 0.001, 1);\nd = d * d;\nK = 4 / (pow(5, d) - 1);\nP = clamp(persistence, 0, 0.999);\n\n// 4-neighbour blur with weighted center, applied to the TRAIL (in2)\n// (wrap is the default boundmode)\nblur = sample(in2, norm) * K\n     + sample(in2, norm + dy)\n     + sample(in2, norm - dy)\n     + sample(in2, norm - dx)\n     + sample(in2, norm + dx);\nblur = blur / (4 + K);\n\n// Decay and reinjection: lerp toward the brush value (in1)\nb = sample(in1, norm);\nres = blur * P + (1 - P) * brush_gain * vec(b.x, b.y, 0, 1);\n\nif (clear_trail > 0) {\n    out1 = vec(0, 0, 0, 1);\n} else {\n    out1 = res;\n}",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "codebox",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 149.0, 586.0, 558.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 176.0, 758.0, 35.0, 22.0 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 1 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 1409.6385542168675, 591.4698795180723, 49.0, 22.0 ],
                    "text": "jit.gl.pix"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 173.0, 871.0, 90.0, 22.0 ],
                    "text": "prepend param"
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 174.0, 32.0, 50.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 173.0, 67.0, 95.0, 22.0 ],
                    "text": "dim $1 $1, bang"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 1222.8915662650602, 899.9036144578313, 201.0, 22.0 ],
                    "text": "jit.gl.videoplane @transform_reset 2"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "jit_gl_texture", "", "" ],
                    "patching_rect": [ 1222.8915662650602, 323.99999999999994, 301.0, 22.0 ],
                    "text": "jit.gl.node main @capture 2 @name trail @type float16"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 2,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "jit.gen",
                        "rect": [ 920.0, 177.0, 600.0, 450.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 291.0, 247.0, 44.0, 22.0 ],
                                    "text": "swiz w"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 252.66666666666669, 298.0, 41.0, 22.0 ],
                                    "text": "swiz z"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 310.0, 165.0, 81.0, 22.0 ],
                                    "text": "param aspect"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 220.0, 29.5, 22.0 ],
                                    "text": "*"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 113.0, 23.0, 22.0 ],
                                    "text": "- 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 76.0, 23.0, 22.0 ],
                                    "text": "* 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 214.33333333333334, 247.0, 41.0, 22.0 ],
                                    "text": "swiz y"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 298.0, 41.0, 22.0 ],
                                    "text": "swiz x"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 338.0, 134.0, 22.0 ],
                                    "text": "vec 0 0 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 176.0, 34.0, 28.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 176.0, 418.0, 35.0, 22.0 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 1 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 3 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 2 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "order": 0,
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "order": 1,
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "order": 2,
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "order": 3,
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 173.0, 265.0, 41.0, 22.0 ],
                    "text": "jit.gen"
                }
            },
            {
                "box": {
                    "filename": "mesh.shader.jxs",
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 173.0, 728.0, 248.0, 22.0 ],
                    "text": "jit.gl.shader @name point @file mesh.shader",
                    "textfile": {
                        "filename": "mesh.shader.jxs",
                        "flags": 0,
                        "embed": 0,
                        "autowatch": 1
                    }
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "button",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 275.0, 66.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patching_rect": [ 173.0, 156.0, 145.0, 22.0 ],
                    "text": "jit.noise 4 float32 100 100"
                }
            },
            {
                "box": {
                    "color": [ 0.059509769082069, 0.501929938793182, 0.998454749584198, 1.0 ],
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_gl_buffer", "" ],
                    "patching_rect": [ 325.0, 324.0, 283.0, 22.0 ],
                    "text": "jit.gl.buffer @type vertex_attr0 @outname state_out"
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "linecount": 9,
                    "maxclass": "newobj",
                    "numinlets": 9,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 173.0, 454.63917525773195, 135.0, 133.0 ],
                    "text": "jit.gl.mesh @point_size 1 @draw_mode points @drawto trail @blend_enable 1 @blend add @blend_mode 6 1 @depth_write 0 @shader point @point_mode square"
                }
            },
            {
                "box": {
                    "filename": "tf.simulation.jxs",
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 173.0, 930.0, 271.0, 22.0 ],
                    "text": "jit.gl.shader @file tf.simulation @name simulation",
                    "textfile": {
                        "filename": "tf.simulation.jxs",
                        "flags": 0,
                        "embed": 0,
                        "autowatch": 1
                    }
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 325.0, 404.0, 326.0, 22.0 ],
                    "text": "jit.gl.tf 1 @shader simulation @texture trail_tex cohort_rules"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 816.8674698795181, 233.73493975903617, 53.0, 22.0 ],
                    "text": "s render"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 804.8192771084338, 103.61445783132531, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 732.5301204819277, 377.10843373493975, 53.0, 22.0 ],
                    "text": "s aspect"
                }
            },
            {
                "box": {
                    "id": "obj-36",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 732.5301204819277, 349.3975903614458, 61.0, 22.0 ],
                    "text": "aspect $3"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 808.4337349397591, 349.3975903614458, 61.0, 22.0 ],
                    "text": "dim $1 $2"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 808.4337349397591, 377.10843373493975, 84.0, 22.0 ],
                    "text": "s window_dim"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 732.5301204819277, 314.45783132530124, 185.0, 22.0 ],
                    "text": "print \"window resized\" @popup 1"
                }
            },
            {
                "box": {
                    "filename": "none",
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 732.5301204819277, 274.6987951807229, 83.0, 22.0 ],
                    "saved_object_attributes": {
                        "embed": 1,
                        "parameter_enable": 0
                    },
                    "text": "v8 @embed 1",
                    "textfile": {
                        "text": "function debounce(fn, delay = 300) {\r\n  let timer;\r\n\r\n  const debounced = (...args) => {\r\n    clearTimeout(timer);\r\n    timer = setTimeout(() => fn(...args), delay);\r\n  };\r\n\r\n  debounced.cancel = () => clearTimeout(timer);\r\n\r\n  return debounced;\r\n}\r\n\r\nconst onList = debounce((x, y) => {\n    const aspect = x / y;\r\n    outlet(0, x, y, aspect);\r\n}, 500);\r\n\r\nfunction list(x, y) {\r\n    onList(x, y);\r\n}",
                        "filename": "none",
                        "flags": 1,
                        "embed": 1,
                        "autowatch": 1
                    }
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 732.5301204819277, 103.61445783132531, 67.0, 22.0 ],
                    "text": "getattr size"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-13",
                    "maxclass": "jit.fpsgui",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 886.7469879518072, 227.710843373494, 80.0, 36.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "linecount": 4,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "jit_matrix", "bang", "" ],
                    "patching_rect": [ 756.6265060240964, 145.7831325301205, 140.0, 64.0 ],
                    "text": "jit.world main @fps 30 @displaylink 0 @sync 0 @erase_color 0 0 0 1 @ortho 2"
                }
            },
            {
                "box": {
                    "attr": "enable",
                    "id": "obj-3",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 325.0, 374.0, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "point_size",
                    "id": "obj-48",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 308.0, 572.0, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "persistence",
                    "id": "obj-61",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1261.44578313253, 411.95180722891564, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "diffusion",
                    "id": "obj-62",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1261.44578313253, 437.2530120481927, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "clear_trail",
                    "id": "obj-63",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1261.44578313253, 462.55421686746985, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "brush_gain",
                    "id": "obj-68",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1261.44578313253, 487.8554216867469, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "fps",
                    "id": "obj-78",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 831.3253012048193, 115.66265060240964, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "fsaa",
                    "id": "obj-32",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1222.8915662650602, 293.8795180722891, 150.0, 22.0 ]
                }
            },
            {
                "box": {
                    "attr": "size",
                    "id": "obj-99",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 984.3373493975904, 115.66265060240964, 282.0, 22.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "order": 1,
                    "source": [ "obj-10", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "order": 0,
                    "source": [ "obj-10", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-14", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-75", 0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-34", 0 ],
                    "source": [ "obj-165", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-166", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-167", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-168", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-169", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-170", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "order": 2,
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "order": 0,
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-36", 0 ],
                    "order": 1,
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-18", 0 ],
                    "order": 1,
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "order": 0,
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "order": 0,
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "order": 1,
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "order": 0,
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "order": 1,
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "source": [ "obj-36", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-94", 3 ],
                    "source": [ "obj-39", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-130", 0 ],
                    "order": 0,
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-49", 0 ],
                    "order": 1,
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-45", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "order": 0,
                    "source": [ "obj-47", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-57", 0 ],
                    "order": 1,
                    "source": [ "obj-47", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-48", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 0 ],
                    "source": [ "obj-49", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "order": 0,
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "order": 1,
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-38", 0 ],
                    "order": 1,
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 0 ],
                    "order": 0,
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "source": [ "obj-57", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 1 ],
                    "source": [ "obj-60", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-61", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-62", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-63", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-74", 0 ],
                    "source": [ "obj-66", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-28", 0 ],
                    "source": [ "obj-67", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-68", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-50", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-67", 0 ],
                    "source": [ "obj-74", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-67", 0 ],
                    "source": [ "obj-75", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-78", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-165", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-94", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-94", 0 ],
                    "source": [ "obj-96", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-99", 0 ]
                }
            }
        ],
        "autosave": 0,
        "bgcolor": [ 0.796078431372549, 0.792156862745098, 0.792156862745098, 1.0 ],
        "editing_bgcolor": [ 0.796078431372549, 0.792156862745098, 0.792156862745098, 1.0 ]
    }
}