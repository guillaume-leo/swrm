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
        "rect": [ 0.0, 26.0, 1852.0, 869.0 ],
        "showontab": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 294.0, 118.0, 826.0, 22.0 ],
                    "text": "route seed morph deviation"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 832.0, 185.0, 87.0, 22.0 ],
                    "text": "prepend select"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 563.0, 185.0, 87.0, 22.0 ],
                    "text": "prepend select"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 294.0, 185.0, 87.0, 22.0 ],
                    "text": "prepend select"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 294.0, 42.0, 42.0, 22.0 ],
                    "text": "r rules"
                }
            },
            {
                "box": {
                    "comment": "",
                    "id": "obj-35",
                    "index": 1,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 302.0, 851.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 833.0, 372.0, 110.0, 22.0 ],
                    "text": "prepend deviations"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 563.0, 372.0, 96.0, 22.0 ],
                    "text": "prepend morphs"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 294.0, 372.0, 88.0, 22.0 ],
                    "text": "prepend seeds"
                }
            },
            {
                "box": {
                    "code": "// rules.js — 8 cohort rules from 3 per-cohort lists: seeds, morphs, deviations (v8)\n//\n// Everything is indexed 0..7: cohort, seeds[c], morphs[c], deviations[c], matrix row.\n//\n// matrix: 4 planes x 20 cols x 8 rows (float32)\n//   col = 2*center + (0: freq, 1: amp), plane = xyzw, row = cohort 0..7\n//\n// 1. base[c]  = randomRule(seeds[c])\n// 2. mixed[c] = interpolation between base[floor(m)] and base[floor(m)+1]\n//               with m = morphs[c] (position along cohorts, clamped to 0..7)\n//               e.g. morph 2.5 = 50% between cohort 2 and cohort 3\n// 3. out[c]   = mutate(mixed[c], deviations[c])  (stream derived from seeds[c])\n//\n// The matrix is a pure function of the three lists.\n\nautowatch = 1;\ninlets = 1;\noutlets = 1;\n\nconst N_COHORTS = 8;\nconst LAST = N_COHORTS - 1;                             // 7\nconst N_CENTERS = 10;\nconst FLOATS_PER_CENTER = 8;                            // freq xyzw + amp xyzw\nconst FLOATS_PER_RULE = N_CENTERS * FLOATS_PER_CENTER;  // 80\nconst MATRIX_COLUMNS = 2 * N_CENTERS;                   // 20\n\nconst base_rules  = new Float32Array(N_COHORTS * FLOATS_PER_RULE);\nconst mixed_rules = new Float32Array(N_COHORTS * FLOATS_PER_RULE);\nconst rules       = new Float32Array(N_COHORTS * FLOATS_PER_RULE);\n\nconst seed_values      = new Array(N_COHORTS).fill(0);\nconst deviation_values = new Array(N_COHORTS).fill(0);\nconst morph_values     = Array.from({ length: N_COHORTS }, (_, c) => c);  // default: own cohort\n\nconst matrix = new JitterMatrix(4, \"float32\", MATRIX_COLUMNS, N_COHORTS);\n\nfunction clampCohort(c) {\n    return Math.max(0, Math.min(LAST, Math.floor(Number(c))));\n}\n\n//------------------------------------ PRNG ------------------------------------\n\nfunction hash32(x) {\n    x = x >>> 0;\n    x ^= x >>> 16;\n    x = Math.imul(x, 0x7feb352d);\n    x ^= x >>> 15;\n    x = Math.imul(x, 0x846ca68b);\n    x ^= x >>> 16;\n    return x >>> 0;\n}\n\n// mulberry32: floats in [0, 1), fully determined by the integer seed\nfunction makeRng(seed) {\n    let s = hash32(Math.floor(seed) >>> 0);\n    return function () {\n        s = (s + 0x6d2b79f5) >>> 0;\n        let t = s;\n        t = Math.imul(t ^ (t >>> 15), t | 1);\n        t ^= t + Math.imul(t ^ (t >>> 7), t | 61);\n        return ((t ^ (t >>> 14)) >>> 0) / 4294967296;\n    };\n}\n\n// separate stream for the mutation, so it never shares numbers with the base\nconst MUTATION_STREAM = 0x85ebca6b;\n\n//------------------------------------ GENERATION ------------------------------\n\n// Fluoddity's generate_random_centers\nfunction randomRule(dst, cohort, rng) {\n    const base = cohort * FLOATS_PER_RULE;\n    for (let i = 0; i < N_CENTERS; i++) {\n        const o = base + i * FLOATS_PER_CENTER;\n        const h0 = rng();\n        const freq_scale = 1.0 + 2.0 * h0 * h0;\n        dst[o + 0] = (h0 * 2.0 - 1.0) * freq_scale;\n        dst[o + 1] = (rng() * 2.0 - 1.0) * freq_scale;\n        dst[o + 2] = (rng() * 2.0 - 1.0) * freq_scale;\n        dst[o + 3] = (rng() * 2.0 - 1.0) * freq_scale;\n        for (let k = 0; k < 4; k++) {\n            dst[o + 4 + k] = rng() * 2.0 - 1.0;\n        }\n    }\n}\n\n// Fluoddity's mutate_rule: additive noise on amplitudes,\n// one multiplicative factor per center on frequencies.\nfunction mutatedRule(dst, src, cohort, amount, rng) {\n    const base = cohort * FLOATS_PER_RULE;\n    for (let i = 0; i < N_CENTERS; i++) {\n        const o = base + i * FLOATS_PER_CENTER;\n        const freq_mult = 1.0 + amount * 0.5 * (rng() - 0.5);\n        for (let k = 0; k < 4; k++) {\n            dst[o + k] = src[o + k] * freq_mult;\n            dst[o + 4 + k] = src[o + 4 + k] + amount * (rng() * 2.0 - 1.0);\n        }\n    }\n}\n\n// Step 1: one random base rule per cohort (only when seeds change)\nfunction regenerateBases() {\n    for (let c = 0; c < N_COHORTS; c++) {\n        randomRule(base_rules, c, makeRng(seed_values[c]));\n    }\n}\n\n// Steps 2 + 3: interpolate along the cohort axis, then mutate\nfunction compose() {\n    for (let c = 0; c < N_COHORTS; c++) {\n        const m = Math.max(0, Math.min(LAST, morph_values[c]));\n        const i0 = Math.floor(m);\n        const i1 = Math.min(i0 + 1, LAST);\n        const t = m - i0;\n        const dst = c * FLOATS_PER_RULE;\n        const a = i0 * FLOATS_PER_RULE;\n        const b = i1 * FLOATS_PER_RULE;\n        for (let j = 0; j < FLOATS_PER_RULE; j++) {\n            mixed_rules[dst + j] = base_rules[a + j] + (base_rules[b + j] - base_rules[a + j]) * t;\n        }\n        mutatedRule(rules, mixed_rules, c, deviation_values[c],\n                    makeRng((seed_values[c] ^ MUTATION_STREAM) >>> 0));\n    }\n}\n\n//------------------------------------ OUTPUT ----------------------------------\n\nfunction output() {\n    matrix.copyarraytomatrix(rules);\n    outlet(0, \"jit_matrix\", matrix.name);\n}\n\n//------------------------------------ LIST HELPER -----------------------------\n\nfunction fillList(dst, args, integer, fallback) {\n    for (let c = 0; c < N_COHORTS; c++) {\n        const v = args[c] !== undefined ? Number(args[c]) : fallback(c);\n        dst[c] = integer ? Math.floor(v) : v;\n    }\n}\n\n//------------------------------------ MESSAGES (lists) ------------------------\n\n// seeds <s0> ... <s7>\nfunction seeds() {\n    fillList(seed_values, arrayfromargs(arguments), true, () => 0);\n    regenerateBases();\n    compose();\n    output();\n}\n\n// morphs <m0> ... <m7>   (default 0 1 2 3 4 5 6 7)\nfunction morphs() {\n    fillList(morph_values, arrayfromargs(arguments), false, (c) => c);\n    compose();\n    output();\n}\n\n// deviations <d0> ... <d7>\nfunction deviations() {\n    fillList(deviation_values, arrayfromargs(arguments), false, () => 0);\n    compose();\n    output();\n}\n\n//------------------------------------ MESSAGES (single cohort) ----------------\n\n// seed <cohort 0..7> <value>\nfunction seed(cohort, value) {\n    seed_values[clampCohort(cohort)] = Math.floor(Number(value));\n    regenerateBases();\n    compose();\n    output();\n}\n\n// morph <cohort 0..7> <position 0..7>\nfunction morph(cohort, value) {\n    morph_values[clampCohort(cohort)] = Number(value);\n    compose();\n    output();\n}\n\n// deviation <cohort 0..7> <amount>\nfunction deviation(cohort, value) {\n    deviation_values[clampCohort(cohort)] = Number(value);\n    compose();\n    output();\n}\n\n//------------------------------------ MISC ------------------------------------\n\n// bang: resend the current matrix\nfunction bang() {\n    output();\n}\n\n// dump: post the three values of every cohort, 0..7\nfunction dump() {\n    post(\"cohort | seed | morph | deviation | center 0 freq\\n\");\n    for (let c = 0; c < N_COHORTS; c++) {\n        const o = c * FLOATS_PER_RULE;\n        const f = Array.from(rules.subarray(o, o + 4), (x) => x.toFixed(3));\n        post(\"  \" + c + \" | \" + seed_values[c] + \" | \" + morph_values[c] +\n             \" | \" + deviation_values[c] + \" | \" + f.join(\" \") + \"\\n\");\n    }\n}\n\nfunction loadbang() {\n    regenerateBases();\n    compose();\n    output();\n}\n\nregenerateBases();\ncompose();",
                    "filename": "none",
                    "fontface": 0,
                    "fontname": "<Monospaced>",
                    "fontsize": 12.0,
                    "id": "obj-29",
                    "maxclass": "v8.codebox",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 294.0, 402.0, 340.0, 200.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    }
                }
            },
            {
                "box": {
                    "id": "obj-63",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 475.0, 226.0, 41.0, 20.0 ],
                    "text": "seeds"
                }
            },
            {
                "box": {
                    "contdata": 1,
                    "id": "obj-65",
                    "maxclass": "multislider",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "orientation": 0,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 294.0, 248.0, 222.0, 84.0 ],
                    "setminmax": [ 0.0, 999.0 ],
                    "setstyle": 1,
                    "settype": 0,
                    "size": 8,
                    "spacing": 5
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 833.0, 223.0, 85.0, 22.0 ],
                    "text": "0 0 0 0 0 0 0 0"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 563.0, 224.0, 85.0, 22.0 ],
                    "text": "0 1 2 3 4 5 6 7"
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 742.0, 226.0, 43.0, 20.0 ],
                    "text": "morph"
                }
            },
            {
                "box": {
                    "contdata": 1,
                    "id": "obj-44",
                    "maxclass": "multislider",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "orientation": 0,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 563.0, 248.0, 222.0, 84.0 ],
                    "setminmax": [ 0.0, 7.0 ],
                    "size": 8,
                    "spacing": 5
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 998.0, 225.0, 57.0, 20.0 ],
                    "text": "deviation"
                }
            },
            {
                "box": {
                    "contdata": 1,
                    "id": "obj-47",
                    "maxclass": "multislider",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "orientation": 0,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 833.0, 247.0, 222.0, 84.0 ],
                    "size": 8,
                    "spacing": 5
                }
            },
            {
                "box": {
                    "depthbuffer": 1,
                    "doublebuffer": 1,
                    "fsaa": 0,
                    "id": "obj-7",
                    "maxclass": "jit.pwindow",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "jit_matrix", "" ],
                    "patching_rect": [ 294.0, 615.0, 196.0, 195.0 ],
                    "pwinoutlettype": 0,
                    "stereo": 0,
                    "sync": 1
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-35", 0 ],
                    "order": 0,
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "order": 1,
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-44", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-44", 0 ],
                    "source": [ "obj-41", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-44", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-32", 0 ],
                    "source": [ "obj-47", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-5", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-5", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-65", 0 ]
                }
            }
        ]
    }
}