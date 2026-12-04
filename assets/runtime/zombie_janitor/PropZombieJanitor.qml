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
    property url textureData68: "maps/textureData68.png"
    property url textureData70: "maps/textureData70.png"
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
        source: node.textureData68
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData70
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796194165629_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796194165629_mesh_mat"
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
            joint_22,
            joint_25,
            rightShoulder,
            rightArm,
            rightForeArm,
            rightHand,
            joint_32,
            joint_33,
            joint_36,
            joint_37,
            joint_40,
            joint_43,
            joint_46,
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
            joint_23,
            joint_26,
            joint_34,
            joint_38,
            joint_41,
            joint_44,
            joint_47,
            joint_52,
            joint_57,
            head,
            joint_14,
            joint_18,
            joint_21,
            joint_24,
            joint_27,
            joint_35,
            joint_39,
            joint_42,
            joint_45,
            joint_48,
            joint_53,
            joint_58
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, 0.0489952, 0, 0, 1, -0.0105602, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.00593232, 0, 0, 1, -0.0144836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.07263, 0, 0, 1, -0.018407, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.151098, 0, 0, 1, -0.0223304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.241336, 0, 0, 1, -0.0262538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0373846, 0, 1, 0, -0.225642, 0, 0, 1, -0.0262538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119776, 0, 1, 0, -0.194255, 0, 0, 1, -0.0301772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.233554, 0, 1, 0, -0.182485, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370873, 0, 1, 0, -0.182485, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.39049, 0, 1, 0, -0.202102, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.40226, 0, 1, 0, -0.221719, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433647, 0, 1, 0, -0.209949, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.457188, 0, 1, 0, -0.213872, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437571, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437571, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433647, 0, 1, 0, -0.155021, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0410832, 0, 1, 0, -0.225642, 0, 0, 1, -0.0262538, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123474, 0, 1, 0, -0.194255, 0, 0, 1, -0.0301772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.237253, 0, 1, 0, -0.182485, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.374571, 0, 1, 0, -0.182485, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394188, 0, 1, 0, -0.202102, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405959, 0, 1, 0, -0.221719, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437346, 0, 1, 0, -0.209949, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460886, 0, 1, 0, -0.213872, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441269, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441269, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437346, 0, 1, 0, -0.155021, 0, 0, 1, -0.038024, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0570016, 0, 1, 0, 0.0843057, 0, 0, 1, -0.0144836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0726952, 0, 1, 0, 0.280475, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0844653, 0, 1, 0, 0.441334, 0, 0, 1, -0.0458708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0607002, 0, 1, 0, 0.0843057, 0, 0, 1, -0.0144836, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0763937, 0, 1, 0, 0.280475, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0881639, 0, 1, 0, 0.441334, 0, 0, 1, -0.0458708, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.296263, 0, 0, 1, -0.0223304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417954, 0, 1, 0, -0.245259, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.476804, 0, 1, 0, -0.217795, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.461111, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.461111, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.453264, 0, 1, 0, -0.147174, 0, 0, 1, -0.0301772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421652, 0, 1, 0, -0.245259, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.480503, 0, 1, 0, -0.217795, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.464809, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.464809, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456963, 0, 1, 0, -0.147174, 0, 0, 1, -0.0301772, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104082, 0, 1, 0, 0.496262, 0, 0, 1, 0.0600608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107781, 0, 1, 0, 0.496262, 0, 0, 1, 0.0600608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00184928, 0, 1, 0, -0.453199, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.429724, 0, 1, 0, -0.260953, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.496421, 0, 1, 0, -0.221719, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.484651, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480728, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.465034, 0, 1, 0, -0.139328, 0, 0, 1, -0.0223304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.433422, 0, 1, 0, -0.260953, 0, 0, 1, -0.0341006, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.50012, 0, 1, 0, -0.221719, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.48835, 0, 1, 0, -0.190332, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.484426, 0, 1, 0, -0.170715, 0, 0, 1, -0.0419474, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468733, 0, 1, 0, -0.139328, 0, 0, 1, -0.0223304, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.108006, 0, 1, 0, 0.492338, 0, 0, 1, 0.0953713, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111704, 0, 1, 0, 0.492338, 0, 0, 1, 0.0953713, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00184928, -0.0489952, 0.0105602)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0549275, 0.00392339)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0666977, 0.00392339)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0784678, 0.00392339)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.090238, 0.00392339)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0549275, -0.00392339)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.156936, 0.0117702)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0392339, 0.0745444, 0.00392339)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0823912, -0.0313871, 0.00392339)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.113778, -0.0117702, 0.00784678)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.137319, 0, 0)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.019617, 0.019617, -0.00392339)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0117702, 0.0196169, 0)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.0156936, 0.0235403, 0)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.0117702, 0.0156936, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0627742, 0.0274637, 0.00392339)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0235404, 0.0039234, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0196169, 0.00392339, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.019617, 0.00392339, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0666977, 0.00784679, 0.00392339)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0235403, 0, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0235403, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_22
                                                objectName: "joint_22"
                                                position: Qt.vector3d(-0.0666977, -0.0117702, 0.00392339)
                                                Node {
                                                    id: joint_23
                                                    objectName: "joint_23"
                                                    position: Qt.vector3d(-0.0235403, 0, 0)
                                                    Node {
                                                        id: joint_24
                                                        objectName: "joint_24"
                                                        position: Qt.vector3d(-0.019617, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_25
                                                objectName: "joint_25"
                                                position: Qt.vector3d(-0.0627742, -0.0274637, 0)
                                                Node {
                                                    id: joint_26
                                                    objectName: "joint_26"
                                                    position: Qt.vector3d(-0.019617, -0.00784679, -0.00784678)
                                                    Node {
                                                        id: joint_27
                                                        objectName: "joint_27"
                                                        position: Qt.vector3d(-0.0117702, -0.00784679, -0.00784678)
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
                                position: Qt.vector3d(0.0392339, 0.0745444, 0.00392339)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0823912, -0.0313871, 0.00392339)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.113778, -0.0117702, 0.00784678)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.137319, 0, 0)
                                            Node {
                                                id: joint_32
                                                objectName: "joint_32"
                                                position: Qt.vector3d(0.019617, 0.019617, -0.00392339)
                                                Node {
                                                    id: joint_33
                                                    objectName: "joint_33"
                                                    position: Qt.vector3d(0.0117702, 0.0196169, 0)
                                                    Node {
                                                        id: joint_34
                                                        objectName: "joint_34"
                                                        position: Qt.vector3d(0.0156936, 0.0235403, 0)
                                                        Node {
                                                            id: joint_35
                                                            objectName: "joint_35"
                                                            position: Qt.vector3d(0.0117702, 0.0156936, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_36
                                                objectName: "joint_36"
                                                position: Qt.vector3d(0.0627743, 0.0274637, 0.00392339)
                                                Node {
                                                    id: joint_37
                                                    objectName: "joint_37"
                                                    position: Qt.vector3d(0.0235403, 0.0039234, 0)
                                                    Node {
                                                        id: joint_38
                                                        objectName: "joint_38"
                                                        position: Qt.vector3d(0.019617, 0.00392339, 0)
                                                        Node {
                                                            id: joint_39
                                                            objectName: "joint_39"
                                                            position: Qt.vector3d(0.0196169, 0.00392339, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_40
                                                objectName: "joint_40"
                                                position: Qt.vector3d(0.0666977, 0.00784679, 0.00392339)
                                                Node {
                                                    id: joint_41
                                                    objectName: "joint_41"
                                                    position: Qt.vector3d(0.0235403, 0, 0)
                                                    Node {
                                                        id: joint_42
                                                        objectName: "joint_42"
                                                        position: Qt.vector3d(0.0235403, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_43
                                                objectName: "joint_43"
                                                position: Qt.vector3d(0.0666977, -0.0117702, 0.00392339)
                                                Node {
                                                    id: joint_44
                                                    objectName: "joint_44"
                                                    position: Qt.vector3d(0.0235403, 0, 0)
                                                    Node {
                                                        id: joint_45
                                                        objectName: "joint_45"
                                                        position: Qt.vector3d(0.019617, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0627743, -0.0274637, 0)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.019617, -0.00784679, -0.00784678)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0117702, -0.00784679, -0.00784678)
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
                    position: Qt.vector3d(-0.0588509, -0.0353105, 0.00392339)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0156936, -0.19617, 0.019617)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0117702, -0.160859, 0.0117702)
                            Node {
                                id: joint_52
                                objectName: "joint_52"
                                position: Qt.vector3d(-0.019617, -0.0549275, -0.105932)
                                Node {
                                    id: joint_53
                                    objectName: "joint_53"
                                    position: Qt.vector3d(-0.00392339, 0.00392339, -0.0353105)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0588509, -0.0353105, 0.00392339)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0156936, -0.19617, 0.019617)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0117702, -0.160859, 0.0117702)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(0.019617, -0.0549275, -0.105932)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(0.00392339, 0.00392339, -0.0353105)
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
                qtmesh_gen3d_1_1796194165629_mesh_mat_material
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
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0259349, -0.0204272, -0.107391)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0612513, 0.0165512, 0.152083)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974414, 0.212861, -0.0484306, 0.0534913)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996345, -0.0209997, 0.0750406, -0.0350093)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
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
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.973152, 0.207892, 0.0535203, -0.083018)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.777015, -0.14563, -0.0509804, 0.610279)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.802954, -0.14611, 0.0930666, -0.570311)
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
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98216, -0.0392364, 0.165601, -0.0799937)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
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
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0259349, -0.0204272, -0.107391)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974414, 0.212861, -0.0484306, 0.053491)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996345, -0.0209998, 0.0750406, -0.0350093)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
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
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.973152, 0.207892, 0.0535203, -0.083018)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.777015, -0.14563, -0.0509804, 0.610279)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.802954, -0.14611, 0.0930665, -0.570311)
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
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98216, -0.0392363, 0.165602, -0.0799937)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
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
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0630975, -0.0174395, -0.153956)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0259349, -0.0204272, -0.107391)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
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
            keyframeSource: "animations/joint_41_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974415, 0.212861, -0.0484305, 0.0534912)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996344, -0.0209998, 0.0750406, -0.0350094)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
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
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.973152, 0.207892, 0.0535202, -0.083018)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.777015, -0.14563, -0.0509803, 0.610279)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.802954, -0.14611, 0.0930664, -0.570311)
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
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98216, -0.0392363, 0.165601, -0.0799937)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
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
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_3.qad"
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
            keyframeSource: "animations/joint_39_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_3.qad"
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
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974415, 0.212861, -0.0484306, 0.0534912)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996345, -0.0209998, 0.0750406, -0.0350092)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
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
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.973152, 0.207892, 0.0535202, -0.0830179)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.777015, -0.14563, -0.0509803, 0.610279)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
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
                value: Qt.quaternion(0.802954, -0.14611, 0.0930665, -0.570311)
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
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98216, -0.0392364, 0.165601, -0.0799938)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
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
