import QtQuick
import QtQuick3D

import QtQuick.Timeline

Node {
    id: node
    // --- game runtime API (added by scripts/import-runtime.py) ---
    property string clip: "Idle"
    readonly property var clips: ["Idle", "Walk", "Run", "Bite"]
    signal clipFinished(string name)

    // Resources
    property url textureData: "maps/textureData.png"
    property url textureData73: "maps/textureData73.png"
    property url textureData75: "maps/textureData75.png"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData73
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData75
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796184815114_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796184815114_mesh_mat"
        baseColorMap: _0_texture
        metalnessMap: _1_texture
        roughnessMap: _1_texture
        metalness: 1
        roughness: 1
        normalMap: _2_texture
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin
        joints: [
            hips,
            spine,
            spine1,
            spine2,
            spine3,
            leftShoulder,
            leftArm,
            leftForeArm,
            leftHand,
            joint_11,
            joint_12,
            joint_15,
            joint_16,
            joint_19,
            joint_23,
            joint_26,
            joint_27,
            rightShoulder,
            rightArm,
            rightForeArm,
            rightHand,
            joint_34,
            joint_35,
            joint_38,
            joint_39,
            joint_42,
            joint_46,
            joint_47,
            joint_50,
            joint_51,
            leftUpLeg,
            leftLeg,
            leftFoot,
            rightUpLeg,
            rightLeg,
            rightFoot,
            neck,
            joint_13,
            joint_17,
            joint_20,
            joint_24,
            joint_28,
            joint_36,
            joint_40,
            joint_43,
            joint_48,
            joint_52,
            joint_57,
            joint_62,
            head,
            joint_14,
            joint_18,
            joint_21,
            joint_25,
            joint_29,
            joint_37,
            joint_41,
            joint_44,
            joint_49,
            joint_53,
            joint_58,
            joint_63
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.00587525, 0, 0, 1, -0.00333851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.0607715, 0, 0, 1, -0.00725968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.12351, 0, 0, 1, -0.0111808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.194091, 0, 0, 1, -0.0190232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.272514, 0, 0, 1, -0.0229443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0296661, 0, 1, 0, -0.260751, 0, 0, 1, -0.0229443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0924047, 0, 1, 0, -0.229381, 0, 0, 1, -0.0268655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.21004, 0, 1, 0, -0.217618, 0, 0, 1, -0.038629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339438, 0, 1, 0, -0.217618, 0, 0, 1, -0.038629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.355123, 0, 1, 0, -0.229381, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370807, 0, 1, 0, -0.241145, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390413, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406098, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390413, 0, 1, 0, -0.221539, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390413, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.386492, 0, 1, 0, -0.201933, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402176, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0330725, 0, 1, 0, -0.260751, 0, 0, 1, -0.0229443, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0958111, 0, 1, 0, -0.229381, 0, 0, 1, -0.0268655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.213446, 0, 1, 0, -0.217618, 0, 0, 1, -0.038629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.342844, 0, 1, 0, -0.217618, 0, 0, 1, -0.038629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.358529, 0, 1, 0, -0.229381, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.374214, 0, 1, 0, -0.241145, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393819, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.409504, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393819, 0, 1, 0, -0.221539, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393819, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.409504, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389898, 0, 1, 0, -0.201933, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405583, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0531931, 0, 1, 0, 0.0215729, 0, 0, 1, -0.00725968, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0688777, 0, 1, 0, 0.237237, 0, 0, 1, -0.0111808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0845624, 0, 1, 0, 0.433295, 0, 0, 1, -0.0268655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0565995, 0, 1, 0, 0.0215729, 0, 0, 1, -0.00333851, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0722841, 0, 1, 0, 0.237237, 0, 0, 1, -0.0111808, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0879688, 0, 1, 0, 0.433295, 0, 0, 1, -0.0268655, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.307805, 0, 0, 1, -0.0190232, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.37865, 0, 1, 0, -0.25683, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421782, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.410019, 0, 1, 0, -0.221539, 0, 0, 1, -0.0503925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406098, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.41394, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382056, 0, 1, 0, -0.25683, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425189, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413425, 0, 1, 0, -0.221539, 0, 0, 1, -0.0503925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425189, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417346, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100247, 0, 1, 0, 0.488191, 0, 0, 1, 0.0554789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103653, 0, 1, 0, 0.488191, 0, 0, 1, 0.0554789, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00170319, 0, 1, 0, -0.476415, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.386492, 0, 1, 0, -0.264672, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433546, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425703, 0, 1, 0, -0.221539, 0, 0, 1, -0.0503925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421782, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421782, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389898, 0, 1, 0, -0.264672, 0, 0, 1, -0.0347078, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436952, 0, 1, 0, -0.233303, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42911, 0, 1, 0, -0.221539, 0, 0, 1, -0.0503925, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436952, 0, 1, 0, -0.209776, 0, 0, 1, -0.0464713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425189, 0, 1, 0, -0.198012, 0, 0, 1, -0.0425501, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104168, 0, 1, 0, 0.48427, 0, 0, 1, 0.0868482, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107575, 0, 1, 0, 0.48427, 0, 0, 1, 0.0868482, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: node3_Idle
        objectName: "3_Idle"
        Node {
            id: trim
            objectName: "trim"
            Node {
                id: hips
                objectName: "Hips"
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0548963, 0.00392116)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0627386, 0.00392116)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0705809, 0.00784232)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0784232, 0.00392116)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0352904, -0.00392116)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.16861, 0.0274481)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0313693, 0.0666597, 0.00392116)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0627386, -0.0313693, 0.00392116)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.117635, -0.0117635, 0.0117635)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.129398, 0, 0)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0156846, 0.0117635, -0.00392116)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0156846, 0.0117635, 0)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00784233, 0.0156847, 0)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0509751, 0.0156846, 0.00392116)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0156847, 0, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0156846, 0, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0117635, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0509751, 0.00392117, 0.00784232)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0196058, 0, 0.00392116)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0156846, 0, 0)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                            position: Qt.vector3d(-0.0117635, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(-0.0509751, -0.00784233, 0.00784232)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(-0.0156847, 0, 0)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(-0.0156846, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0470539, -0.0156846, 0.00392116)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0156846, -0.00392117, 0)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0117635, 0, 0)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: rightShoulder
                                objectName: "RightShoulder"
                                position: Qt.vector3d(0.0313693, 0.0666597, 0.00392116)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0627386, -0.0313693, 0.00392116)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.117635, -0.0117635, 0.0117635)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.129398, 0, 0)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(0.0156846, 0.0117635, -0.00392116)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(0.0156847, 0.0117635, 0)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(0.00784233, 0.0156847, 0)
                                                        Node {
                                                            id: joint_37
                                                            objectName: "joint_37"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_38
                                                objectName: "joint_38"
                                                position: Qt.vector3d(0.0509751, 0.0156846, 0.00392116)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(0.0156846, 0, 0)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(0.0156846, 0, 0)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                            position: Qt.vector3d(0.0117635, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0509751, 0.00392117, 0.00784232)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0196058, 0, 0.00392116)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0156847, 0, 0)
                                                        Node {
                                                            id: joint_45
                                                            objectName: "joint_45"
                                                            position: Qt.vector3d(0.0117635, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0509751, -0.00784233, 0.00784232)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.0156846, 0, 0)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0156846, 0, 0)
                                                        Node {
                                                            id: joint_49
                                                            objectName: "joint_49"
                                                            position: Qt.vector3d(0.0117635, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_50
                                                objectName: "joint_50"
                                                position: Qt.vector3d(0.0470539, -0.0156846, 0.00392116)
                                                Node {
                                                    id: joint_51
                                                    objectName: "joint_51"
                                                    position: Qt.vector3d(0.0156847, -0.00392117, 0)
                                                    Node {
                                                        id: joint_52
                                                        objectName: "joint_52"
                                                        position: Qt.vector3d(0.0117635, 0, 0)
                                                        Node {
                                                            id: joint_53
                                                            objectName: "joint_53"
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                Node {
                    id: leftUpLeg
                    objectName: "LeftUpLeg"
                    position: Qt.vector3d(-0.0548963, -0.0274481, 0.00392116)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0156846, -0.215664, 0.00392116)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0156846, -0.196058, 0.0156846)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(-0.0156846, -0.0548963, -0.0823444)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(-0.00392116, 0.00392118, -0.0313693)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0548963, -0.0274481, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0156846, -0.215664, 0.00784232)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0156846, -0.196058, 0.0156846)
                            Node {
                                id: joint_62
                                objectName: "joint_62"
                                position: Qt.vector3d(0.0156846, -0.0548963, -0.0823444)
                                Node {
                                    id: joint_63
                                    objectName: "joint_63"
                                    position: Qt.vector3d(0.00392117, 0.00392118, -0.0313693)
                                }
                            }
                        }
                    }
                }
            }
        }
        Model {
            id: node3_Idle_mesh
            objectName: "3_Idle_mesh"
            source: "meshes/meshes_0__mesh.mesh"
            skin: skin
            materials: [
                qtmesh_gen3d_1_1796184815114_mesh_mat_material
            ]
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "Idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2967
        currentFrame: 0
        enabled: node.clip === "Idle"
        animations: TimelineAnimation {
            duration: 2967
            from: 0
            to: 2967
            running: node.clip === "Idle"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_53
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.031772, -0.0171658, -0.163352)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0214252, -0.0202893, -0.108407)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0425672, 0.0165388, 0.158333)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.958915, 0.229089, -0.0297942, 0.16466)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979056, -0.0171602, -0.0633022, 0.19274)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996827, -0.0199154, -0.0417018, -0.0648163)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.730394, -0.199691, 0.109128, -0.644003)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.953114, 0.223901, 0.0372067, -0.200147)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.677711, -0.187729, -0.0965378, 0.704377)
            }
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_0.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_0.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
    }
    Timeline {
        id: walk_timeline
        objectName: "Walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1967
        currentFrame: 0
        enabled: node.clip === "Walk"
        animations: TimelineAnimation {
            duration: 1967
            from: 0
            to: 1967
            running: node.clip === "Walk"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_53
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0317721, -0.0171658, -0.163352)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0214252, -0.0202894, -0.108407)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.042567, 0.0165387, 0.158333)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.958915, 0.229089, -0.0297941, 0.16466)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98897, -0.0153262, 0.0253942, 0.145115)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979056, -0.0171602, -0.0633023, 0.19274)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996827, -0.0199153, -0.0417018, -0.0648165)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.730394, -0.199691, 0.109128, -0.644003)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.953114, 0.223901, 0.0372067, -0.200147)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.677711, -0.187729, -0.0965378, 0.704377)
            }
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_1.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_1.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
    }
    Timeline {
        id: run_timeline
        objectName: "Run"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1567
        currentFrame: 0
        enabled: node.clip === "Run"
        animations: TimelineAnimation {
            duration: 1567
            from: 0
            to: 1567
            running: node.clip === "Run"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_53
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_53
            property: "rotation"
            keyframeSource: "animations/joint_53_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0425671, 0.0165388, 0.158333)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.958915, 0.229089, -0.0297941, 0.16466)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996827, -0.0199154, -0.0417018, -0.0648161)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.730394, -0.199692, 0.109128, -0.644003)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.953114, 0.223901, 0.0372067, -0.200147)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.677711, -0.187729, -0.0965378, 0.704377)
            }
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_2.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_2.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
    }
    Timeline {
        id: bite_timeline
        objectName: "Bite"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1167
        currentFrame: 0
        enabled: node.clip === "Bite"
        animations: TimelineAnimation {
            duration: 1167
            from: 0
            to: 1167
            running: node.clip === "Bite"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_53
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0317721, -0.0171658, -0.163352)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078423, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993874, 0.0772432, -0.0772433, -0.0167826)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0425671, 0.0165388, 0.158333)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.958915, 0.229089, -0.0297942, 0.16466)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.730394, -0.199691, 0.109128, -0.644003)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.953113, 0.223901, 0.0372067, -0.200147)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.677711, -0.187729, -0.0965378, 0.704377)
            }
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_3.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00784233, 0.0078423, 0)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
    }
}
