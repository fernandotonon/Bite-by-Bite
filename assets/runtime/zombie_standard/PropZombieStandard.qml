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
    property url textureData67: "maps/textureData67.png"
    property url textureData69: "maps/textureData69.png"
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
        source: node.textureData67
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData69
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796197266080_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796197266080_mesh_mat"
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
            joint_18,
            joint_21,
            joint_24,
            rightShoulder,
            rightArm,
            rightForeArm,
            rightHand,
            joint_31,
            joint_32,
            joint_35,
            joint_36,
            joint_39,
            joint_42,
            joint_45,
            leftUpLeg,
            leftLeg,
            leftFoot,
            rightUpLeg,
            rightLeg,
            rightFoot,
            neck,
            joint_13,
            joint_16,
            joint_19,
            joint_22,
            joint_25,
            joint_33,
            joint_37,
            joint_40,
            joint_43,
            joint_46,
            joint_51,
            joint_56,
            head,
            joint_14,
            joint_17,
            joint_20,
            joint_23,
            joint_26,
            joint_34,
            joint_38,
            joint_41,
            joint_44,
            joint_47,
            joint_52,
            joint_57
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.0258422, 0, 0, 1, -0.02188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.0689696, 0, 0, 1, -0.02188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.123859, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.182669, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.249321, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0294075, 0, 1, 0, -0.237559, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0882176, 0, 1, 0, -0.206193, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.201917, 0, 1, 0, -0.19051, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.339141, 0, 1, 0, -0.18659, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.354823, 0, 1, 0, -0.202272, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362665, 0, 1, 0, -0.217955, 0, 0, 1, -0.02188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39403, 0, 1, 0, -0.214034, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39403, 0, 1, 0, -0.198352, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.397951, 0, 1, 0, -0.18659, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.390109, 0, 1, 0, -0.170907, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0333233, 0, 1, 0, -0.237559, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0921334, 0, 1, 0, -0.206193, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.205833, 0, 1, 0, -0.19051, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.343056, 0, 1, 0, -0.18659, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.358739, 0, 1, 0, -0.202272, 0, 0, 1, -0.0258006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.36658, 0, 1, 0, -0.217955, 0, 0, 1, -0.02188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397946, 0, 1, 0, -0.214034, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417549, 0, 1, 0, -0.221876, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397946, 0, 1, 0, -0.198352, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.401867, 0, 1, 0, -0.18659, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394025, 0, 1, 0, -0.170907, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0411695, 0, 1, 0, 0.00160253, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0646936, 0, 1, 0, 0.232922, 0, 0, 1, -0.010118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0960589, 0, 1, 0, 0.45248, 0, 0, 1, -0.010118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0450853, 0, 1, 0, 0.00160253, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0686093, 0, 1, 0, 0.232922, 0, 0, 1, -0.010118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0999747, 0, 1, 0, 0.45248, 0, 0, 1, -0.010118, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.296369, 0, 0, 1, -0.02188, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.366585, 0, 1, 0, -0.241479, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413633, 0, 1, 0, -0.221876, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417554, 0, 1, 0, -0.202272, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417554, 0, 1, 0, -0.182669, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.409713, 0, 1, 0, -0.163066, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370501, 0, 1, 0, -0.241479, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437153, 0, 1, 0, -0.225797, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42147, 0, 1, 0, -0.202272, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.42147, 0, 1, 0, -0.182669, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413629, 0, 1, 0, -0.163066, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119583, 0, 1, 0, 0.495607, 0, 0, 1, 0.0761369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123499, 0, 1, 0, 0.495607, 0, 0, 1, 0.0761369, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00195788, 0, 1, 0, -0.449275, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370506, 0, 1, 0, -0.257162, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433237, 0, 1, 0, -0.225797, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441078, 0, 1, 0, -0.202272, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437157, 0, 1, 0, -0.178748, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425395, 0, 1, 0, -0.155224, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.374422, 0, 1, 0, -0.257162, 0, 0, 1, -0.0179593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448915, 0, 1, 0, -0.229717, 0, 0, 1, -0.0297213, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444994, 0, 1, 0, -0.202272, 0, 0, 1, -0.033642, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441073, 0, 1, 0, -0.178748, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429311, 0, 1, 0, -0.155224, 0, 0, 1, -0.0375627, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.127424, 0, 1, 0, 0.495607, 0, 0, 1, 0.111423, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.13134, 0, 1, 0, 0.495607, 0, 0, 1, 0.111423, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00195788, 0.0258422, 0.02188)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0431274, 0)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0548894, 0.00392067)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0588101, 0)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0666514, 0)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0470481, -0.00392067)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.152906, 0.0156827)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0313654, 0.0548894, 0)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0588101, -0.0313654, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.1137, -0.0156827, 0)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.137224, -0.00392066, 0.00784135)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0156827, 0.0156827, -0.00784135)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.00784135, 0.0156827, -0.00392067)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00392067, 0.023524, -0.00392067)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.00392067, 0.0156827, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0548894, 0.0274447, -0.00392067)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0196034, 0.00784135, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0196033, 0.00392067, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_18
                                                objectName: "joint_18"
                                                position: Qt.vector3d(-0.0548894, 0.011762, 0)
                                                Node {
                                                    id: joint_19
                                                    objectName: "joint_19"
                                                    position: Qt.vector3d(-0.023524, 0.00392067, 0)
                                                    Node {
                                                        id: joint_20
                                                        objectName: "joint_20"
                                                        position: Qt.vector3d(-0.023524, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_21
                                                objectName: "joint_21"
                                                position: Qt.vector3d(-0.0588101, 0, 0.00392067)
                                                Node {
                                                    id: joint_22
                                                    objectName: "joint_22"
                                                    position: Qt.vector3d(-0.0196034, -0.00392067, 0)
                                                    Node {
                                                        id: joint_23
                                                        objectName: "joint_23"
                                                        position: Qt.vector3d(-0.0196033, -0.00392067, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_24
                                                objectName: "joint_24"
                                                position: Qt.vector3d(-0.0509688, -0.0156827, 0.00392067)
                                                Node {
                                                    id: joint_25
                                                    objectName: "joint_25"
                                                    position: Qt.vector3d(-0.0196034, -0.00784135, 0)
                                                    Node {
                                                        id: joint_26
                                                        objectName: "joint_26"
                                                        position: Qt.vector3d(-0.0156827, -0.00784135, 0)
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
                                position: Qt.vector3d(0.0313654, 0.0548894, 0)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0588101, -0.0313654, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.1137, -0.0156827, 0)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.137224, -0.00392066, 0.00784135)
                                            Node {
                                                id: joint_31
                                                objectName: "joint_31"
                                                position: Qt.vector3d(0.0156827, 0.0156827, -0.00784135)
                                                Node {
                                                    id: joint_32
                                                    objectName: "joint_32"
                                                    position: Qt.vector3d(0.00784135, 0.0156827, -0.00392067)
                                                    Node {
                                                        id: joint_33
                                                        objectName: "joint_33"
                                                        position: Qt.vector3d(0.00392067, 0.023524, -0.00392067)
                                                        Node {
                                                            id: joint_34
                                                            objectName: "joint_34"
                                                            position: Qt.vector3d(0.00392067, 0.0156827, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_35
                                                objectName: "joint_35"
                                                position: Qt.vector3d(0.0548894, 0.0274447, -0.00392067)
                                                Node {
                                                    id: joint_36
                                                    objectName: "joint_36"
                                                    position: Qt.vector3d(0.0196034, 0.00784135, 0)
                                                    Node {
                                                        id: joint_37
                                                        objectName: "joint_37"
                                                        position: Qt.vector3d(0.0196033, 0.00392067, 0)
                                                        Node {
                                                            id: joint_38
                                                            objectName: "joint_38"
                                                            position: Qt.vector3d(0.011762, 0.00392067, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_39
                                                objectName: "joint_39"
                                                position: Qt.vector3d(0.0548894, 0.011762, 0)
                                                Node {
                                                    id: joint_40
                                                    objectName: "joint_40"
                                                    position: Qt.vector3d(0.023524, 0.00392067, 0)
                                                    Node {
                                                        id: joint_41
                                                        objectName: "joint_41"
                                                        position: Qt.vector3d(0.023524, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0588101, 0, 0.00392067)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0196033, -0.00392067, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0196034, -0.00392067, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_45
                                                objectName: "joint_45"
                                                position: Qt.vector3d(0.0509688, -0.0156827, 0.00392067)
                                                Node {
                                                    id: joint_46
                                                    objectName: "joint_46"
                                                    position: Qt.vector3d(0.0196034, -0.00784135, 0)
                                                    Node {
                                                        id: joint_47
                                                        objectName: "joint_47"
                                                        position: Qt.vector3d(0.0156827, -0.00784135, 0)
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
                    position: Qt.vector3d(-0.0431274, -0.0274447, -0.00392067)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.023524, -0.23132, -0.00784135)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0313654, -0.219558, 0)
                            Node {
                                id: joint_51
                                objectName: "joint_51"
                                position: Qt.vector3d(-0.023524, -0.0431274, -0.0862548)
                                Node {
                                    id: joint_52
                                    objectName: "joint_52"
                                    position: Qt.vector3d(-0.00784135, 0, -0.0352861)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0431274, -0.0274447, -0.00392067)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.023524, -0.23132, -0.00784135)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0313654, -0.219558, 0)
                            Node {
                                id: joint_56
                                objectName: "joint_56"
                                position: Qt.vector3d(0.023524, -0.0431274, -0.0862548)
                                Node {
                                    id: joint_57
                                    objectName: "joint_57"
                                    position: Qt.vector3d(0.00784135, 0, -0.0352861)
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
                qtmesh_gen3d_1_1796197266080_mesh_mat_material
            ]
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "Idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3467
        currentFrame: 0
        enabled: node.clip === "Idle"
        animations: TimelineAnimation {
            duration: 3467
            from: 0
            to: 3467
            running: node.clip === "Idle"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0216047, -0.0400369, -0.160991)
            }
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
                value: Qt.quaternion(0.993669, 0.0216189, -0.0260896, -0.10712)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_0.qad"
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
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995185, 0.0238058, -0.0857894, 0.0409967)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98488, 0.0338941, -0.167407, -0.0289311)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985558, 0.0368575, -0.112871, -0.120738)
            }
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.716365, -0.162456, -0.155148, -0.660574)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960394, 0.176091, -0.211963, -0.04132)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.75859, -0.276271, 0.142243, 0.572698)
            }
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.987169, -0.0272361, -0.0222413, 0.15576)
            }
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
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
    }
    Timeline {
        id: walk_timeline
        objectName: "Walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2167
        currentFrame: 0
        enabled: node.clip === "Walk"
        animations: TimelineAnimation {
            duration: 2167
            from: 0
            to: 2167
            running: node.clip === "Walk"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0216048, -0.0400369, -0.160991)
            }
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
                value: Qt.quaternion(0.993669, 0.0216189, -0.0260896, -0.10712)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0221269, 0.0390011, 0.158569)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_1.qad"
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
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995185, 0.0238058, -0.0857895, 0.0409968)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98488, 0.0338941, -0.167407, -0.0289311)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985558, 0.0368575, -0.112871, -0.120738)
            }
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.716365, -0.162456, -0.155148, -0.660574)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.964298, -0.0252214, -0.0699758, -0.254159)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960394, 0.176091, -0.211963, -0.04132)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.75859, -0.276271, 0.142243, 0.572698)
            }
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.987169, -0.027236, -0.0222412, 0.15576)
            }
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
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
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0216188, -0.0260896, -0.10712)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_2.qad"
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
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995185, 0.0238058, -0.0857895, 0.0409968)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985558, 0.0368574, -0.112871, -0.120738)
            }
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.716365, -0.162456, -0.155148, -0.660574)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.964298, -0.0252213, -0.0699758, -0.254159)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960394, 0.176091, -0.211963, -0.0413201)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.75859, -0.276271, 0.142243, 0.572698)
            }
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            keyframeSource: "animations/joint_15_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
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
    }
    Timeline {
        id: bite_timeline
        objectName: "Bite"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1234
        currentFrame: 0
        enabled: node.clip === "Bite"
        animations: TimelineAnimation {
            duration: 1234
            from: 0
            to: 1234
            running: node.clip === "Bite"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.021619, -0.0260895, -0.10712)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0221268, 0.039001, 0.158569)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_3.qad"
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
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960765, 0.173284, 0.216243, 0.0119023)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98488, 0.0338943, -0.167407, -0.0289311)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.716365, -0.162456, -0.155148, -0.660574)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.964298, -0.0252213, -0.0699757, -0.254159)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.960394, 0.176091, -0.211963, -0.0413201)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.75859, -0.276271, 0.142243, 0.572698)
            }
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.987169, -0.0272359, -0.0222412, 0.15576)
            }
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0266508, 0.0114263, 0.185011)
            }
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
    }
}
