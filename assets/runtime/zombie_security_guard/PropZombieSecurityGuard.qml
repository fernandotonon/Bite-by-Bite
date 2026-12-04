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
    property url textureData71: "maps/textureData71.png"
    property url textureData73: "maps/textureData73.png"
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
        source: node.textureData71
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData73
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796196577335_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796196577335_mesh_mat"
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
            joint_26,
            rightShoulder,
            rightArm,
            rightForeArm,
            rightHand,
            joint_33,
            joint_34,
            joint_37,
            joint_38,
            joint_41,
            joint_42,
            joint_45,
            joint_48,
            joint_49,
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
            joint_27,
            joint_35,
            joint_39,
            joint_43,
            joint_46,
            joint_50,
            joint_55,
            joint_60,
            head,
            joint_14,
            joint_18,
            joint_21,
            joint_24,
            joint_28,
            joint_36,
            joint_40,
            joint_44,
            joint_47,
            joint_51,
            joint_56,
            joint_61
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, 0.0460805, 0, 0, 1, -0.00893277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.00487164, 0, 0, 1, -0.0128522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.0675819, 0, 0, 1, -0.0167716, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.14205, 0, 0, 1, -0.0206909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.224358, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0409565, 0, 1, 0, -0.20868, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131103, 0, 1, 0, -0.173405, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.240845, 0, 1, 0, -0.153809, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.381944, 0, 1, 0, -0.157728, 0, 0, 1, -0.0442073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.401541, 0, 1, 0, -0.177325, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417218, 0, 1, 0, -0.193002, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444654, 0, 1, 0, -0.181244, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464251, 0, 1, 0, -0.185164, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444654, 0, 1, 0, -0.165567, 0, 0, 1, -0.0442073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444654, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440734, 0, 1, 0, -0.134212, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456412, 0, 1, 0, -0.130292, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0452701, 0, 1, 0, -0.20868, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.135416, 0, 1, 0, -0.173405, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.245159, 0, 1, 0, -0.153809, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.386257, 0, 1, 0, -0.157728, 0, 0, 1, -0.0442073, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405854, 0, 1, 0, -0.177325, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421532, 0, 1, 0, -0.193002, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448967, 0, 1, 0, -0.181244, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468564, 0, 1, 0, -0.185164, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448967, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.472484, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448967, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.445048, 0, 1, 0, -0.134212, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460726, 0, 1, 0, -0.130292, 0, 0, 1, -0.0324491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0605535, 0, 1, 0, 0.0774356, 0, 0, 1, -0.00893277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0801504, 0, 1, 0, 0.238131, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0879892, 0, 1, 0, 0.37139, 0, 0, 1, -0.0324491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0648671, 0, 1, 0, 0.0774356, 0, 0, 1, -0.00893277, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.084464, 0, 1, 0, 0.238131, 0, 0, 1, -0.0206909, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0923028, 0, 1, 0, 0.37139, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.263552, 0, 0, 1, -0.0167716, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428976, 0, 1, 0, -0.20868, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483848, 0, 1, 0, -0.189083, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.46817, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464251, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.47209, 0, 1, 0, -0.126373, 0, 0, 1, -0.0324491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.43329, 0, 1, 0, -0.20868, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488161, 0, 1, 0, -0.189083, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488161, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468564, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.476403, 0, 1, 0, -0.126373, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103667, 0, 1, 0, 0.410584, 0, 0, 1, 0.0459387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.10798, 0, 1, 0, 0.410584, 0, 0, 1, 0.0459387, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00215681, 0, 1, 0, -0.40073, 0, 0, 1, 0.0616163, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.440734, 0, 1, 0, -0.220438, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.499525, 0, 1, 0, -0.193002, 0, 0, 1, -0.0363685, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483848, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483848, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.483848, 0, 1, 0, -0.122453, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.445048, 0, 1, 0, -0.220438, 0, 0, 1, -0.0246103, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49992, 0, 1, 0, -0.193002, 0, 0, 1, -0.0324491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.49992, 0, 1, 0, -0.165567, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.484242, 0, 1, 0, -0.149889, 0, 0, 1, -0.0402879, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.488161, 0, 1, 0, -0.122453, 0, 0, 1, -0.0285297, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.107586, 0, 1, 0, 0.410584, 0, 0, 1, 0.0772939, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.1119, 0, 1, 0, 0.410584, 0, 0, 1, 0.0772939, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00215681, -0.0460805, 0.00893277)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0509521, 0.00391939)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0627103, 0.00391939)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0744684, 0.00391939)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0823072, 0.00391939)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0391939, -0.00783878)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.137179, -0.0783878)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0431133, 0.0666297, 0.00391939)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.090146, -0.0352745, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.109743, -0.0195969, 0.0156776)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.141098, 0.00391938, 0.00391939)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.019597, 0.019597, -0.00783878)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0156776, 0.0156776, -0.00783879)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.0117582, 0.0156776, -0.00391939)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.0117582, 0.0117582, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0627103, 0.0235164, -0.00391939)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.019597, 0.00391939, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.019597, 0.00391939, -0.00391939)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0156776, 0.00391939, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0627103, 0.00783879, 0)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0235164, 0, -0.00391939)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0156776, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_22
                                                objectName: "joint_22"
                                                position: Qt.vector3d(-0.0627103, -0.00783877, -0.00391939)
                                                Node {
                                                    id: joint_23
                                                    objectName: "joint_23"
                                                    position: Qt.vector3d(-0.019597, 0, 0)
                                                    Node {
                                                        id: joint_24
                                                        objectName: "joint_24"
                                                        position: Qt.vector3d(-0.019597, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_25
                                                objectName: "joint_25"
                                                position: Qt.vector3d(-0.0587909, -0.0235163, -0.00391939)
                                                Node {
                                                    id: joint_26
                                                    objectName: "joint_26"
                                                    position: Qt.vector3d(-0.0156776, -0.00391939, -0.00391939)
                                                    Node {
                                                        id: joint_27
                                                        objectName: "joint_27"
                                                        position: Qt.vector3d(-0.0156776, -0.00391939, -0.00391939)
                                                        Node {
                                                            id: joint_28
                                                            objectName: "joint_28"
                                                            position: Qt.vector3d(-0.0117582, -0.00391939, -0.00391939)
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
                                position: Qt.vector3d(0.0431133, 0.0666297, 0.00391939)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.090146, -0.0352745, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.109743, -0.0195969, 0.0156776)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.141098, 0.00391938, 0.00391939)
                                            Node {
                                                id: joint_33
                                                objectName: "joint_33"
                                                position: Qt.vector3d(0.019597, 0.019597, -0.00783878)
                                                Node {
                                                    id: joint_34
                                                    objectName: "joint_34"
                                                    position: Qt.vector3d(0.0156776, 0.0156776, -0.00783879)
                                                    Node {
                                                        id: joint_35
                                                        objectName: "joint_35"
                                                        position: Qt.vector3d(0.0117582, 0.0156776, -0.00391939)
                                                        Node {
                                                            id: joint_36
                                                            objectName: "joint_36"
                                                            position: Qt.vector3d(0.0117582, 0.0117582, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_37
                                                objectName: "joint_37"
                                                position: Qt.vector3d(0.0627103, 0.0235164, -0.00391939)
                                                Node {
                                                    id: joint_38
                                                    objectName: "joint_38"
                                                    position: Qt.vector3d(0.019597, 0.00391939, 0)
                                                    Node {
                                                        id: joint_39
                                                        objectName: "joint_39"
                                                        position: Qt.vector3d(0.019597, 0.00391939, -0.00391939)
                                                        Node {
                                                            id: joint_40
                                                            objectName: "joint_40"
                                                            position: Qt.vector3d(0.0117582, 0.00391939, -0.00391939)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_41
                                                objectName: "joint_41"
                                                position: Qt.vector3d(0.0627103, 0.00783879, -0.00391939)
                                                Node {
                                                    id: joint_42
                                                    objectName: "joint_42"
                                                    position: Qt.vector3d(0.0235164, 0, 0)
                                                    Node {
                                                        id: joint_43
                                                        objectName: "joint_43"
                                                        position: Qt.vector3d(0.0156776, 0, 0)
                                                        Node {
                                                            id: joint_44
                                                            objectName: "joint_44"
                                                            position: Qt.vector3d(0.0117582, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_45
                                                objectName: "joint_45"
                                                position: Qt.vector3d(0.0627103, -0.00783877, -0.00391939)
                                                Node {
                                                    id: joint_46
                                                    objectName: "joint_46"
                                                    position: Qt.vector3d(0.019597, 0, 0)
                                                    Node {
                                                        id: joint_47
                                                        objectName: "joint_47"
                                                        position: Qt.vector3d(0.0156776, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_48
                                                objectName: "joint_48"
                                                position: Qt.vector3d(0.0587909, -0.0235163, -0.00783878)
                                                Node {
                                                    id: joint_49
                                                    objectName: "joint_49"
                                                    position: Qt.vector3d(0.0156776, -0.00391939, -0.00391939)
                                                    Node {
                                                        id: joint_50
                                                        objectName: "joint_50"
                                                        position: Qt.vector3d(0.0156776, -0.00391939, -0.00391939)
                                                        Node {
                                                            id: joint_51
                                                            objectName: "joint_51"
                                                            position: Qt.vector3d(0.0117582, -0.00391939, 0)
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
                    position: Qt.vector3d(-0.0627103, -0.0313551, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.019597, -0.160695, 0.0156776)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.00783879, -0.133259, 0.00783878)
                            Node {
                                id: joint_55
                                objectName: "joint_55"
                                position: Qt.vector3d(-0.0156776, -0.0391939, -0.0783878)
                                Node {
                                    id: joint_56
                                    objectName: "joint_56"
                                    position: Qt.vector3d(-0.00391939, 0, -0.0313551)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0627103, -0.0313551, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.019597, -0.160695, 0.0117582)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.00783879, -0.133259, 0.00783878)
                            Node {
                                id: joint_60
                                objectName: "joint_60"
                                position: Qt.vector3d(0.0156776, -0.0391939, -0.0744684)
                                Node {
                                    id: joint_61
                                    objectName: "joint_61"
                                    position: Qt.vector3d(0.00391939, 0, -0.0313551)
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
                qtmesh_gen3d_1_1796196577335_mesh_mat_material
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
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_0.qad"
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
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0283612, 0.0563292, 0.152242)
            }
        }
        KeyframeGroup {
            target: joint_50
            property: "rotation"
            keyframeSource: "animations/joint_50_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0319818, -0.120255)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985827, -0.0209283, -0.0710043, -0.15055)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979464, 0.16202, 0.0363912, 0.114352)
            }
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97664, 0.15524, -0.0372738, -0.143825)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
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
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0374041, 0.0387997, 0.179347)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.977917, -0.0228517, 0.108536, -0.177135)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981912, -0.030837, -0.0255769, -0.18505)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966873, -0.0211415, 0.131335, -0.217853)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975808, -0.0246359, -0.073362, 0.204474)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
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
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983658, -0.0254297, 0.12176, 0.130172)
            }
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.792233, -0.155776, 0.0710909, 0.585702)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.752511, -0.220815, 0.102681, -0.611903)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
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
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_1.qad"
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
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0283613, 0.056329, 0.152242)
            }
        }
        KeyframeGroup {
            target: joint_50
            property: "rotation"
            keyframeSource: "animations/joint_50_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0319817, -0.120255)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985827, -0.0209283, -0.0710041, -0.15055)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979464, 0.16202, 0.0363912, 0.114352)
            }
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            keyframeSource: "animations/joint_27_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97664, 0.155239, -0.0372736, -0.143825)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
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
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0374041, 0.0387996, 0.179347)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.977917, -0.0228519, 0.108536, -0.177136)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981912, -0.0308372, -0.0255769, -0.18505)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966873, -0.0211416, 0.131335, -0.217853)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975808, -0.024636, -0.0733619, 0.204474)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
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
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.792233, -0.155776, 0.0710909, 0.585702)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.752511, -0.220815, 0.102681, -0.611903)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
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
            target: joint_51
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0173997, -0.065529, -0.152942)
            }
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
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0283613, 0.0563291, 0.152242)
            }
        }
        KeyframeGroup {
            target: joint_50
            property: "rotation"
            keyframeSource: "animations/joint_50_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0319818, -0.120255)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979464, 0.16202, 0.0363911, 0.114352)
            }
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
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97664, 0.155239, -0.0372736, -0.143825)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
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
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.037404, 0.0387997, 0.179347)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.977917, -0.0228518, 0.108536, -0.177135)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981912, -0.0308371, -0.0255769, -0.18505)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.99294, -0.0371769, 0.111415, -0.0165645)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966873, -0.0211415, 0.131335, -0.217853)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975808, -0.0246359, -0.0733621, 0.204474)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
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
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.792233, -0.155776, 0.0710908, 0.585702)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.752511, -0.220815, 0.102681, -0.611903)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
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
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_3.qad"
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
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0283613, 0.0563291, 0.152242)
            }
        }
        KeyframeGroup {
            target: joint_50
            property: "rotation"
            keyframeSource: "animations/joint_50_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.990627, 0.056345, -0.0319818, -0.120255)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985827, -0.0209283, -0.0710042, -0.15055)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.979464, 0.16202, 0.0363911, 0.114352)
            }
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
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97664, 0.155239, -0.0372737, -0.143825)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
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
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.0374041, 0.0387998, 0.179347)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.977917, -0.0228518, 0.108536, -0.177135)
            }
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981912, -0.0308372, -0.0255769, -0.18505)
            }
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            keyframeSource: "animations/joint_26_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.966873, -0.0211415, 0.131335, -0.217853)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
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
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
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
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.792233, -0.155776, 0.0710909, 0.585702)
            }
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.752511, -0.220815, 0.102681, -0.611903)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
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
    }
}
