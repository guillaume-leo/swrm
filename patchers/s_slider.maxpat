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
        "rect": [ 995.0, 85.0, 525.0, 396.0 ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 358.0, 253.0, 58.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 84.0, 338.0, 58.0, 22.0 ],
                    "text": "s params"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 84.0, 253.0, 108.0, 22.0 ],
                    "varname": "send"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 113.0, 138.0, 130.0, 22.0 ],
                    "restore": [ 0.24229074889867844 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0,
                        "parameter_mappable": 0
                    },
                    "text": "pattr #1",
                    "varname": "#1"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 358.0, 288.0, 229.0, 22.0 ],
                    "text": "setprop paramID #1, bang"
                }
            },
            {
                "box": {
                    "code": "var paramID = null\r\n\r\nfunction bang()\r\n{\r\n    const dict = new Dict(\"params\")\r\n    const params = dict.get(\"data\")\r\n    const param = JSON.parse(JSON.stringify(params)).find(p => p.id === paramID)\r\n    if (param === undefined) {\r\n        return error(`\\n param ${paramID} not found in dict params`)\r\n    } \r\n    if (param.label) this.patcher.getnamed(\"label\").message(\"set\", param.label)\r\n    \r\n    this.patcher.getnamed(\"send\").message(\"set\", param.send, \"$1\")\r\n    const slider = this.patcher.getnamed(\"slider\")\r\n    slider.message(\"min\", param.min)\r\n    slider.message(\"size\", param.max - param.min)\r\n    slider.message(param.default)\r\n    \r\n    if (param.invisible === 1) {\r\n        this.patcher.getnamed(paramID).message(\"invisible\", 1)\r\n    }\r\n    \r\n    if (param.default) this.patcher.getnamed(paramID).setvalueof(param.default)\r\n    \r\n    const box = this.patcher.box\n    if (box) {\n        box.varname = paramID\n    }\r\n    \r\n}",
                    "filename": "none",
                    "fontface": 0,
                    "fontname": "<Monospaced>",
                    "fontsize": 12.0,
                    "id": "obj-26",
                    "maxclass": "v8.codebox",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 358.0, 320.0, 705.0, 528.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    }
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-13",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 44.0, 219.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2.0, 138.0, 72.0, 22.0 ],
                    "text": "prepend set"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.09411764705882353, 0.09411764705882353, 0.09411764705882353, 0.0 ],
                    "fontface": 1,
                    "fontname": "Fira Mono",
                    "fontsize": 10.0,
                    "format": 6,
                    "id": "obj-6",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 84.0, 181.0, 55.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 186.0, 0.0, 52.0, 20.0 ],
                    "triangle": 0,
                    "varname": "number"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.03529411764705882, 0.03529411764705882, 0.03529411764705882, 0.0 ],
                    "elementcolor": [ 0.047058823529411764, 0.047058823529411764, 0.047058823529411764, 1.0 ],
                    "floatoutput": 1,
                    "id": "obj-1",
                    "inputrangemode": 1,
                    "knobcolor": [ 1.0, 1.0, 1.0, 0.0 ],
                    "knobshape": 3,
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 84.0, 73.0, 237.0, 23.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 1.0, 0.0, 237.0, 19.0 ],
                    "relative": 1,
                    "size": 1.0,
                    "thickness": 1.0,
                    "varname": "slider"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 0.81 ],
                    "bubble_bgcolor": [ 0.2196078431372549, 0.2196078431372549, 0.2196078431372549, 0.0 ],
                    "fontface": 1,
                    "fontname": "Fira Mono",
                    "fontsize": 10.0,
                    "id": "obj-9",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 84.0, 37.0, 122.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 1.0, 1.0, 237.0, 18.0 ],
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "label"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-31", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-34", 0 ],
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "order": 1,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "order": 0,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "order": 2,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}