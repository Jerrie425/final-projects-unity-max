{
  "patcher": {
    "fileversion": 1,
    "appversion": {
      "major": 8,
      "minor": 6,
      "revision": 5,
      "architecture": "x64",
      "modernui": 1
    },
    "classnamespace": "box",
    "rect": [
      44.0,
      46.0,
      1120.0,
      630.0
    ],
    "bglocked": 0,
    "openinpresentation": 1,
    "default_fontsize": 12.0,
    "default_fontface": 0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      15.0,
      15.0
    ],
    "gridsnaponopen": 1,
    "objectsnaponopen": 1,
    "toolbarvisible": 1,
    "boxanimatetime": 200,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "bgColor": [
      0.905,
      0.923,
      0.942,
      1.0
    ],
    "boxes": [
      {
        "box": {
          "id": "obj-1",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            15.0,
            450.0,
            32.0
          ],
          "text": "ORBIT LOOM     /     星环织音",
          "fontsize": 20.0,
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "obj-2",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28.0,
            49.0,
            1050.0,
            25.0
          ],
          "text": "01   Score & interface     /     Edit the three circular tracks in Presentation. The four patterns share a single clock.",
          "fontsize": 13.0,
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-3",
          "maxclass": "jsui",
          "numinlets": 1,
          "numoutlets": 8,
          "patching_rect": [
            30.0,
            95.0,
            1120.0,
            630.0
          ],
          "outlettype": [
            "",
            "",
            "",
            "",
            "",
            "",
            "",
            ""
          ],
          "filename": "orbit.js",
          "jsarguments": [],
          "presentation": 1,
          "presentation_rect": [
            0.0,
            0.0,
            1120.0,
            630.0
          ],
          "border": 0,
          "varname": "orbit_panel",
          "parameter_enable": 0
        }
      },
      {
        "box": {
          "id": "obj-4",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            30.0,
            780.0,
            122.0,
            22.0
          ],
          "text": "p Bass",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 5,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              44.0,
              46.0,
              1140.0,
              565.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              15.0,
              15.0
            ],
            "gridsnaponopen": 1,
            "objectsnaponopen": 1,
            "toolbarvisible": 1,
            "boxanimatetime": 200,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "bgColor": [
              0.905,
              0.923,
              0.942,
              1.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    20.0,
                    1070.0,
                    31.0
                  ],
                  "text": "ORBIT LOOM     /     Bass     /     16 stereo players",
                  "fontsize": 19.0,
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    54.0,
                    1070.0,
                    25.0
                  ],
                  "text": "Each address has its own play~ so that a new onset never interrupts the tail on the previous step.",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    97.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 1,
                  "comment": "step start from_ms to_ms duration_ms"
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 17,
                  "patching_rect": [
                    30.0,
                    153.0,
                    1050.0,
                    22.0
                  ],
                  "text": "route 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15",
                  "outlettype": [
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    878.0,
                    92.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 2,
                  "comment": "Silence all on restart"
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    921.0,
                    95.0,
                    190.0,
                    25.0
                  ],
                  "text": "Reset all readers",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    390.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 1,
                  "comment": "Left audio"
                }
              },
              {
                "box": {
                  "id": "obj-8",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    700.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 2,
                  "comment": "Right audio"
                }
              },
              {
                "box": {
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    30.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-10",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    94.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-11",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    158.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-12",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    222.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-13",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    286.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-14",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    350.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-15",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    414.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-16",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    478.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-17",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    542.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-18",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    606.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-19",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    670.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-20",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    734.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-21",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    798.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-22",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    862.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-23",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    926.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-24",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    990.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    39.0,
                    188.0
                  ],
                  "order": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    39.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    105.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    1
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    103.0,
                    188.0
                  ],
                  "order": 1
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    103.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    169.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    2
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    167.0,
                    188.0
                  ],
                  "order": 2
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    167.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    233.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    3
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    231.0,
                    188.0
                  ],
                  "order": 3
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    231.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    297.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    4
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    295.0,
                    188.0
                  ],
                  "order": 4
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    295.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    361.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    5
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    359.0,
                    188.0
                  ],
                  "order": 5
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    359.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    425.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    6
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    423.0,
                    188.0
                  ],
                  "order": 6
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    423.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    489.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    7
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    487.0,
                    188.0
                  ],
                  "order": 7
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    487.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    553.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    8
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    551.0,
                    188.0
                  ],
                  "order": 8
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    551.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    617.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    9
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    615.0,
                    188.0
                  ],
                  "order": 9
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    615.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    681.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    10
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    679.0,
                    188.0
                  ],
                  "order": 10
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    679.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    745.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    11
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    743.0,
                    188.0
                  ],
                  "order": 11
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    743.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    809.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    12
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    807.0,
                    188.0
                  ],
                  "order": 12
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    807.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    873.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    13
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    871.0,
                    188.0
                  ],
                  "order": 13
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    871.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    937.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    14
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    935.0,
                    188.0
                  ],
                  "order": 14
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    935.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1001.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    15
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    999.0,
                    188.0
                  ],
                  "order": 15
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    999.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1065.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              }
            ]
          }
        }
      },
      {
        "box": {
          "id": "obj-5",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            187.0,
            780.0,
            122.0,
            22.0
          ],
          "text": "p Pluck",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 5,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              44.0,
              46.0,
              1140.0,
              565.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              15.0,
              15.0
            ],
            "gridsnaponopen": 1,
            "objectsnaponopen": 1,
            "toolbarvisible": 1,
            "boxanimatetime": 200,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "bgColor": [
              0.905,
              0.923,
              0.942,
              1.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    20.0,
                    1070.0,
                    31.0
                  ],
                  "text": "ORBIT LOOM     /     Pluck     /     16 stereo players",
                  "fontsize": 19.0,
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    54.0,
                    1070.0,
                    25.0
                  ],
                  "text": "Each address has its own play~ so that a new onset never interrupts the tail on the previous step.",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    97.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 1,
                  "comment": "step start from_ms to_ms duration_ms"
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 17,
                  "patching_rect": [
                    30.0,
                    153.0,
                    1050.0,
                    22.0
                  ],
                  "text": "route 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15",
                  "outlettype": [
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    878.0,
                    92.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 2,
                  "comment": "Silence all on restart"
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    921.0,
                    95.0,
                    190.0,
                    25.0
                  ],
                  "text": "Reset all readers",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    390.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 1,
                  "comment": "Left audio"
                }
              },
              {
                "box": {
                  "id": "obj-8",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    700.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 2,
                  "comment": "Right audio"
                }
              },
              {
                "box": {
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    30.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-10",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    94.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-11",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    158.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-12",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    222.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-13",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    286.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-14",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    350.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-15",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    414.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-16",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    478.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-17",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    542.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-18",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    606.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-19",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    670.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-20",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    734.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-21",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    798.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-22",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    862.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-23",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    926.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-24",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    990.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    39.0,
                    188.0
                  ],
                  "order": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    39.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    105.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    1
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    103.0,
                    188.0
                  ],
                  "order": 1
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    103.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    169.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    2
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    167.0,
                    188.0
                  ],
                  "order": 2
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    167.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    233.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    3
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    231.0,
                    188.0
                  ],
                  "order": 3
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    231.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    297.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    4
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    295.0,
                    188.0
                  ],
                  "order": 4
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    295.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    361.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    5
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    359.0,
                    188.0
                  ],
                  "order": 5
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    359.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    425.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    6
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    423.0,
                    188.0
                  ],
                  "order": 6
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    423.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    489.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    7
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    487.0,
                    188.0
                  ],
                  "order": 7
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    487.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    553.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    8
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    551.0,
                    188.0
                  ],
                  "order": 8
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    551.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    617.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    9
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    615.0,
                    188.0
                  ],
                  "order": 9
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    615.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    681.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    10
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    679.0,
                    188.0
                  ],
                  "order": 10
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    679.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    745.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    11
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    743.0,
                    188.0
                  ],
                  "order": 11
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    743.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    809.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    12
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    807.0,
                    188.0
                  ],
                  "order": 12
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    807.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    873.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    13
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    871.0,
                    188.0
                  ],
                  "order": 13
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    871.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    937.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    14
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    935.0,
                    188.0
                  ],
                  "order": 14
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    935.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1001.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    15
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    999.0,
                    188.0
                  ],
                  "order": 15
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    999.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1065.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              }
            ]
          }
        }
      },
      {
        "box": {
          "id": "obj-6",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            344.0,
            780.0,
            122.0,
            22.0
          ],
          "text": "p Bell",
          "outlettype": [
            "signal",
            "signal"
          ],
          "patcher": {
            "fileversion": 1,
            "appversion": {
              "major": 8,
              "minor": 6,
              "revision": 5,
              "architecture": "x64",
              "modernui": 1
            },
            "classnamespace": "box",
            "rect": [
              44.0,
              46.0,
              1140.0,
              565.0
            ],
            "bglocked": 0,
            "openinpresentation": 0,
            "default_fontsize": 12.0,
            "default_fontface": 0,
            "default_fontname": "Arial",
            "gridonopen": 1,
            "gridsize": [
              15.0,
              15.0
            ],
            "gridsnaponopen": 1,
            "objectsnaponopen": 1,
            "toolbarvisible": 1,
            "boxanimatetime": 200,
            "enablehscroll": 1,
            "enablevscroll": 1,
            "bgColor": [
              0.905,
              0.923,
              0.942,
              1.0
            ],
            "boxes": [
              {
                "box": {
                  "id": "obj-1",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    20.0,
                    1070.0,
                    31.0
                  ],
                  "text": "ORBIT LOOM     /     Bell     /     16 stereo players",
                  "fontsize": 19.0,
                  "fontface": 1
                }
              },
              {
                "box": {
                  "id": "obj-2",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    27.0,
                    54.0,
                    1070.0,
                    25.0
                  ],
                  "text": "Each address has its own play~ so that a new onset never interrupts the tail on the previous step.",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-3",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    30.0,
                    97.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 1,
                  "comment": "step start from_ms to_ms duration_ms"
                }
              },
              {
                "box": {
                  "id": "obj-4",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 17,
                  "patching_rect": [
                    30.0,
                    153.0,
                    1050.0,
                    22.0
                  ],
                  "text": "route 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15",
                  "outlettype": [
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    "",
                    ""
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-5",
                  "maxclass": "inlet",
                  "numinlets": 0,
                  "numoutlets": 1,
                  "patching_rect": [
                    878.0,
                    92.0,
                    30.0,
                    30.0
                  ],
                  "outlettype": [
                    ""
                  ],
                  "index": 2,
                  "comment": "Silence all on restart"
                }
              },
              {
                "box": {
                  "id": "obj-6",
                  "maxclass": "comment",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    921.0,
                    95.0,
                    190.0,
                    25.0
                  ],
                  "text": "Reset all readers",
                  "fontsize": 13.0,
                  "fontface": 0
                }
              },
              {
                "box": {
                  "id": "obj-7",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    390.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 1,
                  "comment": "Left audio"
                }
              },
              {
                "box": {
                  "id": "obj-8",
                  "maxclass": "outlet",
                  "numinlets": 1,
                  "numoutlets": 0,
                  "patching_rect": [
                    700.0,
                    485.0,
                    30.0,
                    30.0
                  ],
                  "index": 2,
                  "comment": "Right audio"
                }
              },
              {
                "box": {
                  "id": "obj-9",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    30.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-10",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    94.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-11",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    158.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-12",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    222.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-13",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    286.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-14",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    350.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-15",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    414.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-16",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    478.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-17",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    542.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-18",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    606.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-19",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    670.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-20",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    734.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-21",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    798.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-22",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    862.0,
                    276.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-23",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    926.0,
                    321.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              },
              {
                "box": {
                  "id": "obj-24",
                  "maxclass": "newobj",
                  "numinlets": 1,
                  "numoutlets": 3,
                  "patching_rect": [
                    990.0,
                    231.0,
                    151.0,
                    22.0
                  ],
                  "text": "play~ ol_stereo_atlas 2",
                  "outlettype": [
                    "signal",
                    "signal",
                    "bang"
                  ]
                }
              }
            ],
            "lines": [
              {
                "patchline": {
                  "source": [
                    "obj-3",
                    0
                  ],
                  "destination": [
                    "obj-4",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-9",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    39.0,
                    188.0
                  ],
                  "order": 0
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    39.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-9",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    105.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    1
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-10",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    103.0,
                    188.0
                  ],
                  "order": 1
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    103.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-10",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    169.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    2
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-11",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    167.0,
                    188.0
                  ],
                  "order": 2
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    167.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-11",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    233.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    3
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-12",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    231.0,
                    188.0
                  ],
                  "order": 3
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    231.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-12",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    297.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    4
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-13",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    295.0,
                    188.0
                  ],
                  "order": 4
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    295.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-13",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    361.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    5
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-14",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    359.0,
                    188.0
                  ],
                  "order": 5
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    359.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-14",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    425.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    6
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-15",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    423.0,
                    188.0
                  ],
                  "order": 6
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    423.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-15",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    489.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    7
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-16",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    487.0,
                    188.0
                  ],
                  "order": 7
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    487.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-16",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    553.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    8
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-17",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    551.0,
                    188.0
                  ],
                  "order": 8
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    551.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-17",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    617.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    9
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-18",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    615.0,
                    188.0
                  ],
                  "order": 9
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    615.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-18",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    681.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    10
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-19",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    679.0,
                    188.0
                  ],
                  "order": 10
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    679.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-19",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    745.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    11
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-20",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    743.0,
                    188.0
                  ],
                  "order": 11
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    743.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-20",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    809.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    12
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-21",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    807.0,
                    188.0
                  ],
                  "order": 12
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    807.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-21",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    873.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    13
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-22",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    871.0,
                    188.0
                  ],
                  "order": 13
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    871.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-22",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    937.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    14
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-23",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    935.0,
                    188.0
                  ],
                  "order": 14
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    935.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-23",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1001.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-4",
                    15
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-5",
                    0
                  ],
                  "destination": [
                    "obj-24",
                    0
                  ],
                  "midpoints": [
                    887.0,
                    188.0,
                    999.0,
                    188.0
                  ],
                  "order": 15
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    0
                  ],
                  "destination": [
                    "obj-7",
                    0
                  ],
                  "midpoints": [
                    999.0,
                    394.0,
                    399.0,
                    394.0
                  ]
                }
              },
              {
                "patchline": {
                  "source": [
                    "obj-24",
                    1
                  ],
                  "destination": [
                    "obj-8",
                    0
                  ],
                  "midpoints": [
                    1065.0,
                    432.0,
                    709.0,
                    432.0
                  ]
                }
              }
            ]
          }
        }
      },
      {
        "box": {
          "id": "obj-7",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            30.0,
            1020.0,
            313.0,
            22.0
          ],
          "text": "buffer~ ol_stereo_atlas orbit-atlas.wav",
          "outlettype": [
            "float",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-8",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            30.0,
            987.0,
            440.0,
            25.0
          ],
          "text": "02   Sound bank    /    21 stereo notes, 2 seconds per slot",
          "fontsize": 13.0,
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-9",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            491.0,
            850.0,
            124.0,
            22.0
          ],
          "text": "metro 166.666667",
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-10",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            491.0,
            890.0,
            87.0,
            22.0
          ],
          "text": "deferlow",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-11",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            700.0,
            850.0,
            96.0,
            22.0
          ],
          "text": "qmetro 33",
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-12",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            700.0,
            890.0,
            62.0,
            22.0
          ],
          "text": "frame",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-13",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            700.0,
            785.0,
            96.0,
            22.0
          ],
          "text": "loadmess 1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-14",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            481.0,
            952.0,
            430.0,
            25.0
          ],
          "text": "03   metro drives notes, qmetro refreshes the display",
          "fontsize": 13.0,
          "fontface": 0
        }
      },
      {
        "box": {
          "id": "obj-15",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 2,
          "patching_rect": [
            980.0,
            789.0,
            82.0,
            22.0
          ],
          "text": "line~ 0.",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "obj-16",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            1102.0,
            788.0,
            46.0,
            22.0
          ],
          "text": "stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "obj-17",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            30.0,
            852.0,
            73.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-18",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            30.0,
            889.0,
            127.0,
            22.0
          ],
          "text": "clip~ -0.94 0.94",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-19",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            190.0,
            852.0,
            73.0,
            22.0
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-20",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            190.0,
            889.0,
            127.0,
            22.0
          ],
          "text": "clip~ -0.94 0.94",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "obj-21",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 0,
          "patching_rect": [
            30.0,
            951.0,
            180.0,
            22.0
          ],
          "text": "dac~ 1 2"
        }
      },
      {
        "box": {
          "id": "obj-22",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            881.0,
            886.0,
            315.0,
            25.0
          ],
          "text": "04   Output gain with 22 / 120 ms fades",
          "fontsize": 13.0,
          "fontface": 0
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "obj-3",
            0
          ],
          "destination": [
            "obj-4",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            1
          ],
          "destination": [
            "obj-5",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            2
          ],
          "destination": [
            "obj-6",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            3
          ],
          "destination": [
            "obj-9",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            4
          ],
          "destination": [
            "obj-9",
            0
          ],
          "midpoints": [
            668.0,
            818.0,
            500.0,
            818.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-9",
            0
          ],
          "destination": [
            "obj-10",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-10",
            0
          ],
          "destination": [
            "obj-3",
            0
          ],
          "midpoints": [
            500.0,
            926.0,
            12.0,
            926.0,
            12.0,
            80.0,
            39.0,
            80.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-13",
            0
          ],
          "destination": [
            "obj-11",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-11",
            0
          ],
          "destination": [
            "obj-12",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-12",
            0
          ],
          "destination": [
            "obj-3",
            0
          ],
          "midpoints": [
            709.0,
            938.0,
            7.0,
            938.0,
            7.0,
            75.0,
            39.0,
            75.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            6
          ],
          "destination": [
            "obj-15",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            7
          ],
          "destination": [
            "obj-16",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            0
          ],
          "destination": [
            "obj-4",
            1
          ],
          "order": 0,
          "midpoints": [
            1111.0,
            836.0,
            1166.0,
            836.0,
            1166.0,
            755.0,
            143.0,
            755.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            0
          ],
          "destination": [
            "obj-5",
            1
          ],
          "order": 1,
          "midpoints": [
            1111.0,
            836.0,
            1166.0,
            836.0,
            1166.0,
            755.0,
            300.0,
            755.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-16",
            0
          ],
          "destination": [
            "obj-6",
            1
          ],
          "order": 2,
          "midpoints": [
            1111.0,
            836.0,
            1166.0,
            836.0,
            1166.0,
            755.0,
            457.0,
            755.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-4",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "midpoints": [
            39.0,
            821.0,
            39.0,
            821.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "midpoints": [
            196.0,
            821.0,
            39.0,
            821.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-6",
            0
          ],
          "destination": [
            "obj-17",
            0
          ],
          "midpoints": [
            353.0,
            821.0,
            39.0,
            821.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-17",
            1
          ],
          "order": 0,
          "midpoints": [
            989.0,
            841.0,
            94.0,
            841.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-17",
            0
          ],
          "destination": [
            "obj-18",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-4",
            1
          ],
          "destination": [
            "obj-19",
            0
          ],
          "midpoints": [
            142.0,
            833.0,
            199.0,
            833.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-5",
            1
          ],
          "destination": [
            "obj-19",
            0
          ],
          "midpoints": [
            299.0,
            833.0,
            199.0,
            833.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-6",
            1
          ],
          "destination": [
            "obj-19",
            0
          ],
          "midpoints": [
            456.0,
            833.0,
            199.0,
            833.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-15",
            0
          ],
          "destination": [
            "obj-19",
            1
          ],
          "order": 1,
          "midpoints": [
            989.0,
            847.0,
            254.0,
            847.0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-19",
            0
          ],
          "destination": [
            "obj-20",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-18",
            0
          ],
          "destination": [
            "obj-21",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-20",
            0
          ],
          "destination": [
            "obj-21",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "obj-3",
            5
          ],
          "destination": [
            "obj-21",
            0
          ],
          "midpoints": [
            827.0,
            944.0,
            39.0,
            944.0
          ]
        }
      }
    ],
    "dependency_cache": [
      {
        "name": "orbit.js",
        "patcherrelativepath": ".",
        "type": "TEXT",
        "implicit": 1
      },
      {
        "name": "orbit-atlas.wav",
        "patcherrelativepath": ".",
        "type": "WAVE",
        "implicit": 1
      }
    ],
    "autosave": 0
  }
}