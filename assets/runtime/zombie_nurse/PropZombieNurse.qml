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
    property url textureData70: "maps/textureData70.png"
    property url textureData72: "maps/textureData72.png"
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
        source: node.textureData70
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData72
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796194797382_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796194797382_mesh_mat"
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
            joint_41,
            joint_44,
            joint_45,
            joint_48,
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
            joint_42,
            joint_46,
            joint_49,
            joint_54,
            joint_59,
            head,
            joint_14,
            joint_18,
            joint_21,
            joint_24,
            joint_27,
            joint_35,
            joint_39,
            joint_43,
            joint_47,
            joint_50,
            joint_55,
            joint_60
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.00571308, 0, 0, 1, -0.00485518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.0567051, 0, 0, 1, -0.00877765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.115542, 0, 0, 1, -0.0166226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.182224, 0, 0, 1, -0.0244675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.256751, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0292769, 0, 1, 0, -0.244983, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0881138, 0, 1, 0, -0.217526, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.213633, 0, 1, 0, -0.205759, 0, 0, 1, -0.0480023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362686, 0, 1, 0, -0.201836, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.378376, 0, 1, 0, -0.217526, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.386221, 0, 1, 0, -0.229293, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421523, 0, 1, 0, -0.225371, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437213, 0, 1, 0, -0.229293, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421523, 0, 1, 0, -0.213604, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.421523, 0, 1, 0, -0.197914, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417601, 0, 1, 0, -0.186146, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0334825, 0, 1, 0, -0.244983, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0923195, 0, 1, 0, -0.217526, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.217838, 0, 1, 0, -0.205759, 0, 0, 1, -0.0480023, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366892, 0, 1, 0, -0.201836, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382582, 0, 1, 0, -0.217526, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.394349, 0, 1, 0, -0.229293, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425729, 0, 1, 0, -0.225371, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441419, 0, 1, 0, -0.229293, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425729, 0, 1, 0, -0.213604, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.445341, 0, 1, 0, -0.209681, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425729, 0, 1, 0, -0.197914, 0, 0, 1, -0.0401573, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441419, 0, 1, 0, -0.197914, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421806, 0, 1, 0, -0.186146, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0528117, 0, 1, 0, 0.0217442, 0, 0, 1, -0.00877765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0685015, 0, 1, 0, 0.23748, 0, 0, 1, -0.0166226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0881138, 0, 1, 0, 0.437525, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0570173, 0, 1, 0, 0.0217442, 0, 0, 1, -0.00877765, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0727072, 0, 1, 0, 0.23748, 0, 0, 1, -0.0166226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0923195, 0, 1, 0, 0.437525, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.30382, 0, 0, 1, -0.0244675, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394066, 0, 1, 0, -0.248906, 0, 0, 1, -0.020545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.44898, 0, 1, 0, -0.233216, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.441135, 0, 1, 0, -0.209681, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437213, 0, 1, 0, -0.197914, 0, 0, 1, -0.0362349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433291, 0, 1, 0, -0.182224, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398272, 0, 1, 0, -0.248906, 0, 0, 1, -0.020545, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.453186, 0, 1, 0, -0.233216, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.461031, 0, 1, 0, -0.209681, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.457108, 0, 1, 0, -0.193991, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437496, 0, 1, 0, -0.182224, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103804, 0, 1, 0, 0.49244, 0, 0, 1, 0.0500593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.108009, 0, 1, 0, 0.49244, 0, 0, 1, 0.0500593, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00210282, 0, 1, 0, -0.480331, 0, 0, 1, -0.00485518, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.401911, 0, 1, 0, -0.260673, 0, 0, 1, -0.0166226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.460748, 0, 1, 0, -0.233216, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456825, 0, 1, 0, -0.209681, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452903, 0, 1, 0, -0.193991, 0, 0, 1, -0.0323124, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445058, 0, 1, 0, -0.174379, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.406116, 0, 1, 0, -0.260673, 0, 0, 1, -0.0166226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.464953, 0, 1, 0, -0.233216, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.472798, 0, 1, 0, -0.209681, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468876, 0, 1, 0, -0.193991, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.449264, 0, 1, 0, -0.174379, 0, 0, 1, -0.02839, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107726, 0, 1, 0, 0.49244, 0, 0, 1, 0.081439, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.111932, 0, 1, 0, 0.49244, 0, 0, 1, 0.081439, 0, 0, 0, 1)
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
                    position: Qt.vector3d(0, 0.050992, 0.00392246)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0588369, 0.00784493)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0666819, 0.00784492)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0745268, 0.00784493)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0470695, -0.00784493)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.176511, -0.0196123)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0313797, 0.0627594, 0.00784493)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0588369, -0.0274572, 0.00392246)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.125519, -0.0117674, 0.0117674)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.149054, -0.00392246, -0.00784492)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0156898, 0.0156898, -0.00784492)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.00784492, 0.0117674, -0.00392246)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00784492, 0.0196123, -0.00784492)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.00784492, 0.0117674, -0.00392246)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0588369, 0.0235348, -0.00392246)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0156898, 0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0117674, 0.00392246, -0.00392246)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0117674, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0588369, 0.0117674, 0)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0196123, -0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0156898, 0, -0.00392246)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_22
                                                objectName: "joint_22"
                                                position: Qt.vector3d(-0.0588369, -0.00392246, 0)
                                                Node {
                                                    id: joint_23
                                                    objectName: "joint_23"
                                                    position: Qt.vector3d(-0.0156898, 0, -0.00392246)
                                                    Node {
                                                        id: joint_24
                                                        objectName: "joint_24"
                                                        position: Qt.vector3d(-0.0156898, -0.00392246, -0.00392246)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_25
                                                objectName: "joint_25"
                                                position: Qt.vector3d(-0.0549145, -0.0156898, -0.00392246)
                                                Node {
                                                    id: joint_26
                                                    objectName: "joint_26"
                                                    position: Qt.vector3d(-0.0156898, -0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_27
                                                        objectName: "joint_27"
                                                        position: Qt.vector3d(-0.0117674, -0.00784492, -0.00392246)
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
                                position: Qt.vector3d(0.0313797, 0.0627594, 0.00784493)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0588369, -0.0274572, 0.00392246)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.125519, -0.0117674, 0.0117674)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.149054, -0.00392246, -0.00784492)
                                            Node {
                                                id: joint_32
                                                objectName: "joint_32"
                                                position: Qt.vector3d(0.0156898, 0.0156898, -0.00784492)
                                                Node {
                                                    id: joint_33
                                                    objectName: "joint_33"
                                                    position: Qt.vector3d(0.0117674, 0.0117674, -0.00392246)
                                                    Node {
                                                        id: joint_34
                                                        objectName: "joint_34"
                                                        position: Qt.vector3d(0.00392246, 0.0196123, -0.00784492)
                                                        Node {
                                                            id: joint_35
                                                            objectName: "joint_35"
                                                            position: Qt.vector3d(0.00784492, 0.0117674, -0.00392246)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_36
                                                objectName: "joint_36"
                                                position: Qt.vector3d(0.0588369, 0.0235348, -0.00392246)
                                                Node {
                                                    id: joint_37
                                                    objectName: "joint_37"
                                                    position: Qt.vector3d(0.0156898, 0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_38
                                                        objectName: "joint_38"
                                                        position: Qt.vector3d(0.0117674, 0.00392246, -0.00392246)
                                                        Node {
                                                            id: joint_39
                                                            objectName: "joint_39"
                                                            position: Qt.vector3d(0.0117674, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_40
                                                objectName: "joint_40"
                                                position: Qt.vector3d(0.0588369, 0.0117674, 0)
                                                Node {
                                                    id: joint_41
                                                    objectName: "joint_41"
                                                    position: Qt.vector3d(0.0196123, -0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_42
                                                        objectName: "joint_42"
                                                        position: Qt.vector3d(0.0156898, 0, -0.00392246)
                                                        Node {
                                                            id: joint_43
                                                            objectName: "joint_43"
                                                            position: Qt.vector3d(0.0117674, 0, -0.00392246)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_44
                                                objectName: "joint_44"
                                                position: Qt.vector3d(0.0588369, -0.00392246, 0)
                                                Node {
                                                    id: joint_45
                                                    objectName: "joint_45"
                                                    position: Qt.vector3d(0.0156898, 0, -0.00392246)
                                                    Node {
                                                        id: joint_46
                                                        objectName: "joint_46"
                                                        position: Qt.vector3d(0.0156898, -0.00392246, -0.00392246)
                                                        Node {
                                                            id: joint_47
                                                            objectName: "joint_47"
                                                            position: Qt.vector3d(0.0117674, 0, -0.00392246)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_48
                                                objectName: "joint_48"
                                                position: Qt.vector3d(0.0549145, -0.0156898, -0.00392246)
                                                Node {
                                                    id: joint_49
                                                    objectName: "joint_49"
                                                    position: Qt.vector3d(0.0156898, -0.00392246, -0.00392246)
                                                    Node {
                                                        id: joint_50
                                                        objectName: "joint_50"
                                                        position: Qt.vector3d(0.0117674, -0.00784492, -0.00392246)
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
                    position: Qt.vector3d(-0.0549145, -0.0274572, 0.00392246)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0156899, -0.215735, 0.00784493)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0196123, -0.200046, 0.0156899)
                            Node {
                                id: joint_54
                                objectName: "joint_54"
                                position: Qt.vector3d(-0.0156898, -0.0549145, -0.0823717)
                                Node {
                                    id: joint_55
                                    objectName: "joint_55"
                                    position: Qt.vector3d(-0.00392246, 0, -0.0313797)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0549145, -0.0274572, 0.00392246)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0156899, -0.215735, 0.00784493)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0196123, -0.200046, 0.0156899)
                            Node {
                                id: joint_59
                                objectName: "joint_59"
                                position: Qt.vector3d(0.0156898, -0.0549145, -0.0823717)
                                Node {
                                    id: joint_60
                                    objectName: "joint_60"
                                    position: Qt.vector3d(0.00392246, 0, -0.0313797)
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
                qtmesh_gen3d_1_1796194797382_mesh_mat_material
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
            target: joint_50
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0300764, -0.0342838, -0.160959)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0216189, -0.0300364, -0.106081)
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
                value: Qt.quaternion(0.986329, -0.0287005, 0.033299, 0.158815)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.959779, -0.0628719, -0.0286902, -0.272119)
            }
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_0.qad"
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
                value: Qt.quaternion(0.955416, 0.233329, 0.165994, 0.0719989)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983573, -0.0610087, -0.0254284, 0.167976)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966999, 0.233983, -0.0860818, -0.0524902)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97629, -0.0374522, 0.0173517, 0.212494)
            }
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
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
                value: Qt.quaternion(0.982309, 0.0266508, 0.0182661, 0.184462)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_0.qad"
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
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.96895, 0.0381158, 0.218616, -0.109038)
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
            keyframeSource: "animations/joint_22_rotation_0.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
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
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.754066, -0.249548, 0.190504, 0.576904)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_0.qad"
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
            target: joint_50
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0300764, -0.0342839, -0.160959)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.021619, -0.0300364, -0.106081)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0287005, 0.033299, 0.158815)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.959779, -0.0628719, -0.0286902, -0.272119)
            }
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989392, 0.0193935, -0.0510838, -0.134606)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985487, -0.0161126, 0.158497, 0.0586086)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.955416, 0.233328, 0.165993, 0.0719988)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983573, -0.0610088, -0.0254285, 0.167976)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986416, -0.0288492, -0.159932, 0.0239558)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966999, 0.233983, -0.0860817, -0.05249)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97629, -0.0374522, 0.0173517, 0.212494)
            }
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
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
                value: Qt.quaternion(0.982309, 0.0266508, 0.018266, 0.184462)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.96895, 0.0381157, 0.218616, -0.109038)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994144, -0.0320786, 0.0866678, -0.0560172)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990672, -0.0192921, 0.13244, 0.0256342)
            }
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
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
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.754066, -0.249548, 0.190504, 0.576904)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_1.qad"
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
            target: joint_50
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0300764, -0.0342839, -0.16096)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0287006, 0.0332991, 0.158815)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.99707, 0.060288, 0.044912, 0.01416)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.959779, -0.062872, -0.0286903, -0.272119)
            }
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989392, 0.0193936, -0.0510837, -0.134606)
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.955416, 0.233329, 0.165994, 0.071999)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983573, -0.0610088, -0.0254285, 0.167977)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966999, 0.233983, -0.0860817, -0.0524901)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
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
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_2.qad"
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
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.96895, 0.0381158, 0.218616, -0.109038)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994144, -0.0320785, 0.0866679, -0.0560172)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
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
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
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
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.754066, -0.249548, 0.190504, 0.576904)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_2.qad"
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
            target: joint_50
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0300765, -0.0342838, -0.160959)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_3.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0287005, 0.0332991, 0.158815)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.99707, 0.060288, 0.044912, 0.01416)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.959779, -0.0628719, -0.0286902, -0.272119)
            }
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_3.qad"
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
                value: Qt.quaternion(0.955416, 0.233328, 0.165993, 0.071999)
            }
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983573, -0.0610087, -0.0254286, 0.167976)
            }
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986416, -0.0288491, -0.159932, 0.0239558)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966999, 0.233983, -0.0860817, -0.0524901)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97629, -0.0374522, 0.0173517, 0.212494)
            }
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0266508, 0.018266, 0.184462)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.987825, 0.017639, 0.133789, -0.0774027)
            }
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.96895, 0.0381159, 0.218616, -0.109038)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994144, -0.0320785, 0.0866678, -0.0560172)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990672, -0.019292, 0.13244, 0.0256342)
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
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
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
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.754066, -0.249548, 0.190504, 0.576904)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            keyframeSource: "animations/joint_33_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
    }
}
