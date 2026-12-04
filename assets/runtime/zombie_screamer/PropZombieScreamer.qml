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
        id: qtmesh_gen3d_1_1796195903407_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796195903407_mesh_mat"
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
            joint_36,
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
            joint_37,
            joint_41,
            joint_44,
            joint_47,
            joint_52,
            joint_57
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.0725646, 0, 0, 1, 0.00121258, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.119651, 0, 0, 1, -0.00271131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.166738, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.225596, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.292303, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0216031, 0, 1, 0, -0.284455, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0726136, 0, 1, 0, -0.264835, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.182483, 0, 1, 0, -0.24914, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.300199, 0, 1, 0, -0.245216, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.315895, 0, 1, 0, -0.256988, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.327667, 0, 1, 0, -0.268759, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.347286, 0, 1, 0, -0.260911, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.347286, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.347286, 0, 1, 0, -0.237368, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343362, 0, 1, 0, -0.225596, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0254836, 0, 1, 0, -0.284455, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0764942, 0, 1, 0, -0.264835, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.186363, 0, 1, 0, -0.24914, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.30408, 0, 1, 0, -0.245216, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.319776, 0, 1, 0, -0.256988, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331547, 0, 1, 0, -0.268759, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351167, 0, 1, 0, -0.260911, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351167, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.351167, 0, 1, 0, -0.237368, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.347243, 0, 1, 0, -0.225596, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0451464, 0, 1, 0, -0.0490213, 0, 0, 1, -0.00271131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060842, 0, 1, 0, 0.198184, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0843853, 0, 1, 0, 0.441465, 0, 0, 1, -0.0223308, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.049027, 0, 1, 0, -0.0490213, 0, 0, 1, -0.00271131, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0647226, 0, 1, 0, 0.198184, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0882659, 0, 1, 0, 0.441465, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.331541, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.335514, 0, 1, 0, -0.284455, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362982, 0, 1, 0, -0.264835, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362982, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362982, 0, 1, 0, -0.237368, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.355134, 0, 1, 0, -0.221673, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.339395, 0, 1, 0, -0.284455, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366862, 0, 1, 0, -0.264835, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366862, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366862, 0, 1, 0, -0.237368, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.359014, 0, 1, 0, -0.221673, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100081, 0, 1, 0, 0.4964, 0, 0, 1, 0.0365276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103961, 0, 1, 0, 0.4964, 0, 0, 1, 0.0365276, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00194029, 0, 1, 0, -0.476725, 0, 0, 1, 0.0247559, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343362, 0, 1, 0, -0.296226, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.374753, 0, 1, 0, -0.264835, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378677, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.374753, 0, 1, 0, -0.233444, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.366906, 0, 1, 0, -0.221673, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.347243, 0, 1, 0, -0.296226, 0, 0, 1, -0.00663521, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378634, 0, 1, 0, -0.264835, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382558, 0, 1, 0, -0.24914, 0, 0, 1, -0.0184069, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378634, 0, 1, 0, -0.233444, 0, 0, 1, -0.014483, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.370786, 0, 1, 0, -0.221673, 0, 0, 1, -0.0105591, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.104005, 0, 1, 0, 0.4964, 0, 0, 1, 0.0679187, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107885, 0, 1, 0, 0.4964, 0, 0, 1, 0.0679187, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00194029, 0.0725646, -0.00121258)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0470867, 0.00392389)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0470867, 0.00392389)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0588584, 0.00392389)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0667062, 0.00392389)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0392389, -0.00784778)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.145184, -0.0313911)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0235434, 0.0588584, 0.00392389)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0510106, -0.0196195, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.109869, -0.0156956, -0.00392389)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.117717, -0.00392389, 0.00392389)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0156955, 0.0117717, -0.00392389)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0117717, 0.0117717, -0.00392389)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00784779, 0.0156956, 0)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.00784779, 0.0117717, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0470867, 0.0156956, 0.00392389)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0156956, 0.00392389, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0117717, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_18
                                                objectName: "joint_18"
                                                position: Qt.vector3d(-0.0470867, 0.00392389, 0.00392389)
                                                Node {
                                                    id: joint_19
                                                    objectName: "joint_19"
                                                    position: Qt.vector3d(-0.0156956, 0, 0)
                                                    Node {
                                                        id: joint_20
                                                        objectName: "joint_20"
                                                        position: Qt.vector3d(-0.0156956, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_21
                                                objectName: "joint_21"
                                                position: Qt.vector3d(-0.0470867, -0.00784779, 0.00392389)
                                                Node {
                                                    id: joint_22
                                                    objectName: "joint_22"
                                                    position: Qt.vector3d(-0.0156956, 0, 0)
                                                    Node {
                                                        id: joint_23
                                                        objectName: "joint_23"
                                                        position: Qt.vector3d(-0.0117717, -0.00392389, -0.00392389)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_24
                                                objectName: "joint_24"
                                                position: Qt.vector3d(-0.0431628, -0.0196194, 0.00392389)
                                                Node {
                                                    id: joint_25
                                                    objectName: "joint_25"
                                                    position: Qt.vector3d(-0.0117717, -0.00392389, -0.00392389)
                                                    Node {
                                                        id: joint_26
                                                        objectName: "joint_26"
                                                        position: Qt.vector3d(-0.0117717, 0, -0.00392389)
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
                                position: Qt.vector3d(0.0235434, 0.0588584, 0.00392389)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0510106, -0.0196195, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.109869, -0.0156956, -0.00392389)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.117717, -0.00392389, 0.00392389)
                                            Node {
                                                id: joint_31
                                                objectName: "joint_31"
                                                position: Qt.vector3d(0.0156956, 0.0117717, -0.00392389)
                                                Node {
                                                    id: joint_32
                                                    objectName: "joint_32"
                                                    position: Qt.vector3d(0.0117717, 0.0117717, -0.00392389)
                                                    Node {
                                                        id: joint_33
                                                        objectName: "joint_33"
                                                        position: Qt.vector3d(0.00784779, 0.0156956, 0)
                                                        Node {
                                                            id: joint_34
                                                            objectName: "joint_34"
                                                            position: Qt.vector3d(0.00784779, 0.0117717, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_35
                                                objectName: "joint_35"
                                                position: Qt.vector3d(0.0470867, 0.0156956, 0.00392389)
                                                Node {
                                                    id: joint_36
                                                    objectName: "joint_36"
                                                    position: Qt.vector3d(0.0156956, 0.00392389, 0)
                                                    Node {
                                                        id: joint_37
                                                        objectName: "joint_37"
                                                        position: Qt.vector3d(0.0117717, 0, 0)
                                                        Node {
                                                            id: joint_38
                                                            objectName: "joint_38"
                                                            position: Qt.vector3d(0.0117717, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_39
                                                objectName: "joint_39"
                                                position: Qt.vector3d(0.0470867, 0.00392389, 0.00392389)
                                                Node {
                                                    id: joint_40
                                                    objectName: "joint_40"
                                                    position: Qt.vector3d(0.0156956, 0, 0)
                                                    Node {
                                                        id: joint_41
                                                        objectName: "joint_41"
                                                        position: Qt.vector3d(0.0156956, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0470867, -0.00784779, 0.00392389)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0156956, 0, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0117717, -0.00392389, -0.00392389)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_45
                                                objectName: "joint_45"
                                                position: Qt.vector3d(0.0431628, -0.0196194, 0.00392389)
                                                Node {
                                                    id: joint_46
                                                    objectName: "joint_46"
                                                    position: Qt.vector3d(0.0117717, -0.00392389, -0.00392389)
                                                    Node {
                                                        id: joint_47
                                                        objectName: "joint_47"
                                                        position: Qt.vector3d(0.0117717, 0, -0.00392389)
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
                    position: Qt.vector3d(-0.0470867, -0.0235434, 0.00392389)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0156956, -0.247205, 0.00784778)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0235434, -0.243281, 0.0117717)
                            Node {
                                id: joint_51
                                objectName: "joint_51"
                                position: Qt.vector3d(-0.0156956, -0.0549345, -0.0588584)
                                Node {
                                    id: joint_52
                                    objectName: "joint_52"
                                    position: Qt.vector3d(-0.00392389, 0, -0.0313911)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0470867, -0.0235434, 0.00392389)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0156956, -0.247205, 0.00784778)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0235434, -0.243281, 0.00784778)
                            Node {
                                id: joint_56
                                objectName: "joint_56"
                                position: Qt.vector3d(0.0156956, -0.0549345, -0.0549345)
                                Node {
                                    id: joint_57
                                    objectName: "joint_57"
                                    position: Qt.vector3d(0.00392389, 0, -0.0313911)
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
                qtmesh_gen3d_1_1796195903407_mesh_mat_material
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0216189, -0.0361545, -0.104155)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0200112, -0.122816)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970051, 0.21752, -0.0201719, 0.106201)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.978152, -0.052826, 0.144491, 0.139826)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0266509, 0.0289622, 0.183087)
            }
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
            keyframeSource: "animations/joint_42_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.746774, -0.137849, 0.0586339, -0.647988)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982057, 0.0447764, 0.173594, -0.0585139)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            keyframeSource: "animations/joint_13_rotation_0.qad"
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
                value: Qt.quaternion(0.810657, -0.0243041, 0.0655912, 0.581329)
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
                value: Qt.quaternion(0.974508, 0.0714358, 0.207751, 0.0455091)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.021619, -0.0361546, -0.104155)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_1.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0200111, -0.122816)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_1.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.978152, -0.052826, 0.144491, 0.139826)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0266508, 0.0289622, 0.183087)
            }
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
            keyframeSource: "animations/joint_42_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.746774, -0.137849, 0.0586339, -0.647988)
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
            keyframeSource: "animations/joint_24_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982057, 0.0447764, 0.173594, -0.058514)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.967835, 0.210624, 0.0241532, -0.135458)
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
                value: Qt.quaternion(0.810657, -0.024304, 0.0655911, 0.581329)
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
                value: Qt.quaternion(0.974508, 0.0714358, 0.207751, 0.0455091)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0145646, -0.041457, -0.161422)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0216189, -0.0361546, -0.104155)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0200112, -0.122815)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970051, 0.21752, -0.0201719, 0.1062)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.978152, -0.052826, 0.144491, 0.139826)
            }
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
            keyframeSource: "animations/joint_42_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.746774, -0.137849, 0.0586338, -0.647988)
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
            keyframeSource: "animations/joint_24_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982057, 0.0447764, 0.173594, -0.0585139)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.967835, 0.210624, 0.0241532, -0.135458)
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
            keyframeSource: "animations/joint_12_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.974508, 0.0714358, 0.207751, 0.045509)
            }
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
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_3.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.0563452, -0.0200112, -0.122816)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.978152, -0.0528261, 0.144491, 0.139826)
            }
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0266507, 0.0289622, 0.183087)
            }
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
            keyframeSource: "animations/joint_39_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.746774, -0.137849, 0.0586339, -0.647988)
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
                value: Qt.quaternion(0.942998, 0.0171859, 0.289884, -0.16256)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982057, 0.0447764, 0.173594, -0.058514)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.967835, 0.210624, 0.0241532, -0.135458)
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
                value: Qt.quaternion(0.810657, -0.024304, 0.0655912, 0.581329)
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
                value: Qt.quaternion(0.974508, 0.0714357, 0.207751, 0.0455092)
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
            keyframeSource: "animations/joint_20_rotation_3.qad"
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
