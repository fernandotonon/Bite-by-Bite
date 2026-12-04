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
        id: qtmesh_gen3d_1_1796173259930_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796173259930_mesh_mat"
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
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.0245238, 0, 0, 1, 0.00216053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.0715689, 0, 0, 1, -0.0017599, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.130375, 0, 0, 1, -0.00960074, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.193102, 0, 0, 1, -0.0135212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.26367, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0337542, 0, 1, 0, -0.251908, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104322, 0, 1, 0, -0.220545, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225855, 0, 1, 0, -0.197022, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378751, 0, 1, 0, -0.189182, 0, 0, 1, 0.00216053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398354, 0, 1, 0, -0.204863, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.410115, 0, 1, 0, -0.220545, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441478, 0, 1, 0, -0.208784, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46108, 0, 1, 0, -0.208784, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441478, 0, 1, 0, -0.197022, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441478, 0, 1, 0, -0.185261, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433637, 0, 1, 0, -0.1735, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.453239, 0, 1, 0, -0.169579, 0, 0, 1, 0.0178422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0368134, 0, 1, 0, -0.251908, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107381, 0, 1, 0, -0.220545, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.228914, 0, 1, 0, -0.197022, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.381811, 0, 1, 0, -0.189182, 0, 0, 1, 0.00216053, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.401413, 0, 1, 0, -0.204863, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413174, 0, 1, 0, -0.220545, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444537, 0, 1, 0, -0.208784, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46414, 0, 1, 0, -0.208784, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444537, 0, 1, 0, -0.197022, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444537, 0, 1, 0, -0.185261, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46414, 0, 1, 0, -0.185261, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436697, 0, 1, 0, -0.1735, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456299, 0, 1, 0, -0.169579, 0, 0, 1, 0.0178422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0376746, 0, 1, 0, 0.00291915, 0, 0, 1, -0.00568032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0455155, 0, 1, 0, 0.222463, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0611972, 0, 1, 0, 0.410643, 0, 0, 1, -0.0331233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0446543, 0, 1, 0, 0.00291915, 0, 0, 1, -0.00568032, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0564155, 0, 1, 0, 0.222463, 0, 0, 1, -0.0174416, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0681768, 0, 1, 0, 0.410643, 0, 0, 1, -0.0331233, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.302874, 0, 0, 1, -0.0135212, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417956, 0, 1, 0, -0.236227, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.476762, 0, 1, 0, -0.212704, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46108, 0, 1, 0, -0.197022, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46108, 0, 1, 0, -0.185261, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.468921, 0, 1, 0, -0.165659, 0, 0, 1, 0.0217626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421015, 0, 1, 0, -0.236227, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479821, 0, 1, 0, -0.212704, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46414, 0, 1, 0, -0.197022, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479821, 0, 1, 0, -0.181341, 0, 0, 1, 0.0178422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.47198, 0, 1, 0, -0.165659, 0, 0, 1, 0.0217626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0807993, 0, 1, 0, 0.453768, 0, 0, 1, 0.053126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0838585, 0, 1, 0, 0.453768, 0, 0, 1, 0.053126, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0015296, 0, 1, 0, -0.440089, 0, 0, 1, -0.0370437, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425797, 0, 1, 0, -0.247988, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.492444, 0, 1, 0, -0.216625, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480682, 0, 1, 0, -0.193102, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.476762, 0, 1, 0, -0.181341, 0, 0, 1, 0.0178422, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480682, 0, 1, 0, -0.165659, 0, 0, 1, 0.0256831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428856, 0, 1, 0, -0.247988, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495503, 0, 1, 0, -0.216625, 0, 0, 1, 0.0100014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483742, 0, 1, 0, -0.193102, 0, 0, 1, 0.0139218, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495503, 0, 1, 0, -0.181341, 0, 0, 1, 0.0217626, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483742, 0, 1, 0, -0.165659, 0, 0, 1, 0.0256831, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0847197, 0, 1, 0, 0.449847, 0, 0, 1, 0.0884098, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0877789, 0, 1, 0, 0.449847, 0, 0, 1, 0.0884098, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.0015296, 0.0245238, -0.00216053)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0470451, 0.00392042)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0588063, 0.00784085)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0627268, 0.00392042)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0705676, 0.00392042)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0392042, -0.00392042)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.137215, 0.0235225)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0352838, 0.0588064, 0.00392042)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0705676, -0.0313634, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.121533, -0.0235225, 0)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.152897, -0.00784086, -0.0196021)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0196021, 0.0156817, -0.00784085)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0117613, 0.0156817, 0)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00784084, 0.0156817, -0.00392042)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.00784084, 0.0117613, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0627268, 0.0196021, -0.00784085)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0196021, 0, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0156817, 0.00392042, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0156817, 0.00392042, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0627268, 0.00784086, -0.00784085)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0196021, 0, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0196021, -0.00392044, -0.00392042)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                            position: Qt.vector3d(-0.0196021, 0, -0.00392042)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(-0.0627268, -0.00392042, -0.00784085)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(-0.0196021, 0, -0.00392042)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(-0.0156817, -0.00392042, -0.00392042)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0548859, -0.0156817, -0.0117613)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0196021, -0.00392042, -0.00392042)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0156817, -0.00392044, -0.00392042)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                            position: Qt.vector3d(-0.0117612, 0, -0.00392042)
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
                                position: Qt.vector3d(0.0352838, 0.0588064, 0.00392042)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0705676, -0.0313634, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.121533, -0.0235225, 0)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.152896, -0.00784086, -0.0196021)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(0.0196021, 0.0156817, -0.00784085)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(0.0117613, 0.0156817, 0)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(0.00784084, 0.0156817, -0.00392042)
                                                        Node {
                                                            id: joint_37
                                                            objectName: "joint_37"
                                                            position: Qt.vector3d(0.00784084, 0.0117613, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_38
                                                objectName: "joint_38"
                                                position: Qt.vector3d(0.0627268, 0.0196021, -0.00784085)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(0.0196021, 0, 0)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(0.0156817, 0.00392042, 0)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                            position: Qt.vector3d(0.0156817, 0.00392042, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0627268, 0.00784086, -0.00784085)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0196021, 0, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0196021, -0.00392044, -0.00392042)
                                                        Node {
                                                            id: joint_45
                                                            objectName: "joint_45"
                                                            position: Qt.vector3d(0.0156817, 0, -0.00392042)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0627268, -0.00392042, -0.00784085)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.0196021, 0, -0.00392042)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0156817, -0.00392042, -0.00392042)
                                                        Node {
                                                            id: joint_49
                                                            objectName: "joint_49"
                                                            position: Qt.vector3d(0.0156817, 0, -0.00392042)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_50
                                                objectName: "joint_50"
                                                position: Qt.vector3d(0.0548859, -0.0156817, -0.0117613)
                                                Node {
                                                    id: joint_51
                                                    objectName: "joint_51"
                                                    position: Qt.vector3d(0.0196021, -0.00392042, -0.00392042)
                                                    Node {
                                                        id: joint_52
                                                        objectName: "joint_52"
                                                        position: Qt.vector3d(0.0156817, -0.00392044, -0.00392042)
                                                        Node {
                                                            id: joint_53
                                                            objectName: "joint_53"
                                                            position: Qt.vector3d(0.0117613, 0, -0.00392042)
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
                    position: Qt.vector3d(-0.0392042, -0.027443, 0.00784085)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.00784085, -0.219544, 0.0117613)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0156817, -0.18818, 0.0156817)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(-0.0196021, -0.0431246, -0.0862493)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(-0.00392042, 0.00392044, -0.0352838)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0431247, -0.027443, 0.00784085)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0117613, -0.219544, 0.0117613)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0117613, -0.18818, 0.0156817)
                            Node {
                                id: joint_62
                                objectName: "joint_62"
                                position: Qt.vector3d(0.0156817, -0.0431246, -0.0862493)
                                Node {
                                    id: joint_63
                                    objectName: "joint_63"
                                    position: Qt.vector3d(0.00392042, 0.00392044, -0.0352838)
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
                qtmesh_gen3d_1_1796173259930_mesh_mat_material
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
            property: "rotation"
            keyframeSource: "animations/joint_53_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985343, -0.0353175, 0.0241442, -0.165135)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972929, 0.0157079, -0.0296863, -0.228653)
            }
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0660395, -0.0181386, 0.160532)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, -0.0326978, -0.0297291, 0.202329)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97654, -0.0310683, -0.0170682, 0.2124)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960556, -0.0606572, -0.0135563, -0.27105)
            }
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
                value: Qt.quaternion(0.975819, 0.180708, 0.118518, 0.0327835)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.915809, -0.10011, -0.0142323, 0.388677)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970729, -0.0418093, -0.195316, 0.133371)
            }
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
            keyframeSource: "animations/joint_27_rotation_0.qad"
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
                value: Qt.quaternion(0.977155, -0.0276336, 0.0192768, -0.20984)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.738904, -0.268565, 0.0360505, -0.616923)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974626, 0.182269, -0.113941, -0.0624559)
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
                value: Qt.quaternion(0.775348, -0.362572, -0.113071, 0.504571)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979578, -0.0469699, -0.188008, 0.0536058)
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
            property: "rotation"
            keyframeSource: "animations/joint_53_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985343, -0.0353175, 0.0241442, -0.165135)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972929, 0.0157079, -0.0296863, -0.228653)
            }
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0256421, -0.0142301, -0.108456)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0660395, -0.0181386, 0.160532)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, -0.0326979, -0.029729, 0.202329)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960557, -0.0606572, -0.0135563, -0.27105)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.997265, -0.0342639, -0.0162015, -0.0634554)
            }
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
                value: Qt.quaternion(0.975819, 0.180708, 0.118518, 0.0327836)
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
                value: Qt.quaternion(0.970729, -0.0418092, -0.195316, 0.133371)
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
            keyframeSource: "animations/joint_27_rotation_1.qad"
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
                value: Qt.quaternion(0.977155, -0.0276337, 0.0192769, -0.20984)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.738904, -0.268565, 0.0360506, -0.616923)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974626, 0.182268, -0.113941, -0.0624558)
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
                value: Qt.quaternion(0.775348, -0.362572, -0.113071, 0.504571)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979578, -0.0469698, -0.188007, 0.0536058)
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
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0660395, -0.0181386, 0.160532)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, -0.0326979, -0.029729, 0.202329)
            }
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
                value: Qt.quaternion(0.975819, 0.180708, 0.118518, 0.0327835)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97073, -0.0418094, -0.195316, 0.133371)
            }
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
                value: Qt.quaternion(0.977155, -0.0276337, 0.0192768, -0.20984)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.738904, -0.268565, 0.0360505, -0.616923)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974626, 0.182269, -0.113941, -0.062456)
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
                value: Qt.quaternion(0.775348, -0.362572, -0.113071, 0.504571)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979578, -0.04697, -0.188008, 0.0536058)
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
            property: "rotation"
            keyframeSource: "animations/joint_53_rotation_3.qad"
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
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993874, 0.0910555, -0.0607037, -0.0154484)
            }
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0660397, -0.0181385, 0.160532)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, -0.0326979, -0.0297291, 0.202329)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960556, -0.0606572, -0.0135563, -0.27105)
            }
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
                value: Qt.quaternion(0.975819, 0.180708, 0.118518, 0.0327835)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970729, -0.0418092, -0.195316, 0.133371)
            }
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
                value: Qt.quaternion(0.738904, -0.268565, 0.0360505, -0.616923)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974626, 0.182268, -0.113941, -0.0624559)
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
                value: Qt.quaternion(0.775348, -0.362572, -0.113071, 0.504571)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979578, -0.0469698, -0.188007, 0.053606)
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
