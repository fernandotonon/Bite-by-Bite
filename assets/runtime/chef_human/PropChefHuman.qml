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
        id: qtmesh_gen3d_1_1796170563402_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796170563402_mesh_mat"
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
            joint_19,
            joint_20,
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
            joint_46,
            joint_47,
            joint_50,
            leftUpLeg,
            leftLeg,
            leftFoot,
            rightUpLeg,
            rightLeg,
            rightFoot,
            neck,
            joint_13,
            joint_16,
            joint_21,
            joint_24,
            joint_28,
            joint_36,
            joint_40,
            joint_44,
            joint_48,
            joint_51,
            joint_57,
            joint_62,
            head,
            joint_14,
            joint_17,
            joint_22,
            joint_25,
            joint_29,
            joint_37,
            joint_41,
            joint_42,
            joint_49,
            joint_52,
            joint_58,
            joint_63,
            joint_45
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, 0.0270207, 0, 0, 1, 0.023091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.0200035, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.0748651, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.141483, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.212019, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0255639, 0, 1, 0, -0.200263, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843442, 0, 1, 0, -0.172832, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221498, 0, 1, 0, -0.164995, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.386083, 0, 1, 0, -0.164995, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.409595, 0, 1, 0, -0.176751, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.42527, 0, 1, 0, -0.188507, 0, 0, 1, 0.00741625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444863, 0, 1, 0, -0.168914, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444863, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464457, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444863, 0, 1, 0, -0.153239, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440945, 0, 1, 0, -0.145401, 0, 0, 1, 0.0309284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456619, 0, 1, 0, -0.141483, 0, 0, 1, 0.034847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0292977, 0, 1, 0, -0.200263, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.088078, 0, 1, 0, -0.172832, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225232, 0, 1, 0, -0.164995, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.389817, 0, 1, 0, -0.164995, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.413329, 0, 1, 0, -0.176751, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429004, 0, 1, 0, -0.188507, 0, 0, 1, 0.00741625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448597, 0, 1, 0, -0.168914, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468191, 0, 1, 0, -0.168914, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448597, 0, 1, 0, -0.153239, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468191, 0, 1, 0, -0.14932, 0, 0, 1, 0.023091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.444678, 0, 1, 0, -0.145401, 0, 0, 1, 0.0309284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0451573, 0, 1, 0, 0.0544515, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0569134, 0, 1, 0, 0.230792, 0, 0, 1, -0.00433981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0804255, 0, 1, 0, 0.395377, 0, 0, 1, -0.0082585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0488911, 0, 1, 0, 0.0544515, 0, 0, 1, 0.0191723, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0606472, 0, 1, 0, 0.230792, 0, 0, 1, -0.00433981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0841593, 0, 1, 0, 0.395377, 0, 0, 1, -0.0082585, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.259043, 0, 0, 1, 0.00741625, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437026, 0, 1, 0, -0.200263, 0, 0, 1, 0.00349756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464457, 0, 1, 0, -0.168914, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.48405, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464457, 0, 1, 0, -0.14932, 0, 0, 1, 0.023091, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.468375, 0, 1, 0, -0.137564, 0, 0, 1, 0.0387657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.44076, 0, 1, 0, -0.200263, 0, 0, 1, 0.00349756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483865, 0, 1, 0, -0.172832, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.487784, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.483865, 0, 1, 0, -0.14932, 0, 0, 1, 0.0270097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460353, 0, 1, 0, -0.141483, 0, 0, 1, 0.034847, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103938, 0, 1, 0, 0.434564, 0, 0, 1, 0.0583592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107671, 0, 1, 0, 0.434564, 0, 0, 1, 0.0583592, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0018669, 0, 1, 0, -0.396197, 0, 0, 1, -0.039608, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.448782, 0, 1, 0, -0.2081, 0, 0, 1, 0.00349756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480131, 0, 1, 0, -0.172832, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.499725, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480131, 0, 1, 0, -0.14932, 0, 0, 1, 0.0270097, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.480131, 0, 1, 0, -0.137564, 0, 0, 1, 0.0387657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452516, 0, 1, 0, -0.2081, 0, 0, 1, 0.00349756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495621, 0, 1, 0, -0.176751, 0, 0, 1, 0.0113349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448597, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49954, 0, 1, 0, -0.14932, 0, 0, 1, 0.0309284, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.472109, 0, 1, 0, -0.137564, 0, 0, 1, 0.0387657, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107856, 0, 1, 0, 0.430645, 0, 0, 1, 0.08579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.11159, 0, 1, 0, 0.430645, 0, 0, 1, 0.08579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49954, 0, 1, 0, -0.161076, 0, 0, 1, 0.0152536, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.0018669, -0.0270207, -0.023091)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0470242, 0.00391869)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0548616, 0)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0666177, 0.00391869)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0705363, 0.00391869)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0470242, 0.00391869)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.137154, 0.0470242)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0274308, 0.0587803, 0.00391869)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0587803, -0.0274308, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.137154, -0.00783737, 0)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.164585, 0, 0)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0235121, 0.0117561, 0)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0156747, 0.011756, 0.00391869)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.0117561, 0.0117561, 0.00391869)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.0117561, 0.00783737, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0587803, 0.00391868, 0)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0195934, 0, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0156747, 0.00391869, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0117561, 0.00391869, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0587803, -0.00391869, -0.00391869)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0195934, 0, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0195934, 0, 0)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                            position: Qt.vector3d(-0.0156747, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(-0.0587803, -0.0117561, -0.00783737)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(-0.0195934, -0.00391868, -0.00391869)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(-0.0156747, 0, -0.00391869)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0548616, -0.0195934, -0.0195934)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0156747, -0.00391868, -0.00391869)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0117561, -0.00391869, -0.00391869)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                            position: Qt.vector3d(-0.0117561, 0, 0)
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
                                position: Qt.vector3d(0.0274308, 0.0587803, 0.00391869)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0587803, -0.0274308, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.137154, -0.00783737, 0)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.164585, 0, 0)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(0.0235121, 0.0117561, 0)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(0.0156747, 0.011756, 0.00391869)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(0.0117561, 0.0117561, 0.00391869)
                                                        Node {
                                                            id: joint_37
                                                            objectName: "joint_37"
                                                            position: Qt.vector3d(0.0117561, 0.00783737, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_38
                                                objectName: "joint_38"
                                                position: Qt.vector3d(0.0587803, 0.00391868, 0)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(0.0195934, 0, 0)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(0.0156747, 0.00391869, 0)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                            position: Qt.vector3d(0.0117561, 0.00391869, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0587803, -0.00391869, -0.00391869)
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0587803, -0.0117561, -0.00783737)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.0195934, -0.00391868, -0.00391869)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0156747, 0, -0.00391869)
                                                        Node {
                                                            id: joint_49
                                                            objectName: "joint_49"
                                                            position: Qt.vector3d(0.0156747, 0, -0.00391869)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_50
                                                objectName: "joint_50"
                                                position: Qt.vector3d(0.0548616, -0.0195934, -0.0195934)
                                                Node {
                                                    id: joint_51
                                                    objectName: "joint_51"
                                                    position: Qt.vector3d(0.0156748, -0.00391868, -0.00391869)
                                                    Node {
                                                        id: joint_52
                                                        objectName: "joint_52"
                                                        position: Qt.vector3d(0.011756, -0.00391869, -0.00391869)
                                                        Node {
                                                            id: joint_53
                                                            objectName: "joint_53"
                                                            position: Qt.vector3d(0.0117561, 0, 0)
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
                    position: Qt.vector3d(-0.0470242, -0.0274308, 0.00391869)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0117561, -0.176341, 0.0235121)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0235121, -0.164585, 0.00391869)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(-0.0235121, -0.0391869, -0.0666177)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(-0.00391869, 0.00391868, -0.0274308)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0470242, -0.0274308, 0.00391869)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0117561, -0.176341, 0.0235121)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0235121, -0.164585, 0.00391869)
                            Node {
                                id: joint_62
                                objectName: "joint_62"
                                position: Qt.vector3d(0.0235121, -0.0391869, -0.0666177)
                                Node {
                                    id: joint_63
                                    objectName: "joint_63"
                                    position: Qt.vector3d(0.00391869, 0.00391868, -0.0274308)
                                }
                            }
                        }
                    }
                }
            }
        }
        Node {
            id: joint_43
            objectName: "joint_43"
            position: Qt.vector3d(0.468191, 0.161076, -0.0152536)
            Node {
                id: joint_44
                objectName: "joint_44"
                position: Qt.vector3d(0.0195935, 0, 0)
                Node {
                    id: joint_45
                    objectName: "joint_45"
                    position: Qt.vector3d(0.011756, 0, 0)
                }
            }
        }
        Model {
            id: node3_Idle_mesh
            objectName: "3_Idle_mesh"
            source: "meshes/meshes_0__mesh.mesh"
            skin: skin
            materials: [
                qtmesh_gen3d_1_1796170563402_mesh_mat_material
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
            target: joint_29
            property: "rotation"
            keyframeSource: "animations/joint_29_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0532414, -0.0272674, 0.163959)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.924789, -0.075171, -0.0418427, 0.370626)
            }
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.952565, -0.0310807, -0.115999, 0.279638)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.93838, 0.180588, 0.256038, -0.145862)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.708659, -0.13924, -0.377415, 0.579632)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0226239, -0.0171208, 0.185108)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996992, -0.0210795, -0.0594575, 0.0450241)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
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
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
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
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.955532, -0.0223185, -0.172495, 0.238131)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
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
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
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
            target: joint_29
            property: "rotation"
            keyframeSource: "animations/joint_29_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0532414, -0.0272675, 0.163959)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.924789, -0.075171, -0.0418427, 0.370626)
            }
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.952565, -0.0310807, -0.115998, 0.279638)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.93838, 0.180588, 0.256038, -0.145862)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.708659, -0.13924, -0.377415, 0.579631)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0226239, -0.0171207, 0.185108)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996992, -0.0210795, -0.0594575, 0.0450242)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994829, -0.0128083, -0.0681122, 0.0742477)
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
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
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
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.955532, -0.0223185, -0.172495, 0.238131)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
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
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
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
            target: joint_29
            property: "rotation"
            keyframeSource: "animations/joint_29_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0532414, -0.0272674, 0.163959)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.924789, -0.075171, -0.0418426, 0.370626)
            }
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.952565, -0.0310808, -0.115999, 0.279638)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.93838, 0.180588, 0.256038, -0.145862)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.708659, -0.13924, -0.377415, 0.579632)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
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
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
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
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.955532, -0.0223186, -0.172496, 0.238131)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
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
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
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
            target: joint_29
            property: "rotation"
            keyframeSource: "animations/joint_29_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0532415, -0.0272673, 0.163959)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.924789, -0.075171, -0.0418428, 0.370626)
            }
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.952565, -0.0310807, -0.115999, 0.279638)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.93838, 0.180588, 0.256038, -0.145862)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.708659, -0.13924, -0.377415, 0.579631)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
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
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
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
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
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
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
    }
}
