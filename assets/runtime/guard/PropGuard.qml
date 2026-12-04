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
        id: qtmesh_gen3d_1_1796177743403_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796177743403_mesh_mat"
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
            joint_40,
            joint_43,
            joint_44,
            joint_47,
            leftUpLeg,
            leftLeg,
            rightUpLeg,
            rightLeg,
            neck,
            joint_13,
            joint_17,
            joint_20,
            joint_23,
            joint_26,
            joint_34,
            joint_37,
            joint_41,
            joint_45,
            joint_48,
            leftFoot,
            rightFoot,
            head,
            joint_14,
            joint_18,
            joint_21,
            joint_24,
            joint_27,
            joint_35,
            joint_38,
            joint_42,
            joint_46,
            joint_49,
            joint_53,
            joint_57
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.0373707, 0, 0, 1, -0.0219756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.0923137, 0, 0, 1, -0.0259001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.15903, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.233596, 0, 0, 1, -0.0337491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.319935, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0374829, 0, 1, 0, -0.304237, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119897, 0, 1, 0, -0.272841, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.225859, 0, 1, 0, -0.253218, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.351443, 0, 1, 0, -0.261067, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.363216, 0, 1, 0, -0.28069, 0, 0, 1, -0.0337491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.371065, 0, 1, 0, -0.296388, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402461, 0, 1, 0, -0.292463, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.422084, 0, 1, 0, -0.300312, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402461, 0, 1, 0, -0.28069, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406386, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402461, 0, 1, 0, -0.249294, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0410071, 0, 1, 0, -0.304237, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123422, 0, 1, 0, -0.272841, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229383, 0, 1, 0, -0.253218, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.354967, 0, 1, 0, -0.261067, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366741, 0, 1, 0, -0.28069, 0, 0, 1, -0.0337491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.37459, 0, 1, 0, -0.300312, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405986, 0, 1, 0, -0.292463, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405986, 0, 1, 0, -0.28069, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.40991, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429533, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.405986, 0, 1, 0, -0.249294, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0571054, 0, 1, 0, -0.0020502, 0, 0, 1, -0.0219756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0688789, 0, 1, 0, 0.237344, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0606296, 0, 1, 0, -0.0020502, 0, 0, 1, -0.0219756, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0724031, 0, 1, 0, 0.237344, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.355255, 0, 0, 1, -0.0259001, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.371065, 0, 1, 0, -0.31601, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.437782, 0, 1, 0, -0.308161, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.426008, 0, 1, 0, -0.284614, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.426008, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.418159, 0, 1, 0, -0.245369, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.37459, 0, 1, 0, -0.31601, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.425608, 0, 1, 0, -0.300312, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429533, 0, 1, 0, -0.284614, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.449155, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421684, 0, 1, 0, -0.245369, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0845769, 0, 1, 0, 0.445343, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0881011, 0, 1, 0, 0.445343, 0, 0, 1, -0.0376736, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00176214, 0, 1, 0, -0.488688, 0, 0, 1, 0.0172694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.37499, 0, 1, 0, -0.331708, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.45348, 0, 1, 0, -0.312086, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445631, 0, 1, 0, -0.288539, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.445631, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433857, 0, 1, 0, -0.245369, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.378514, 0, 1, 0, -0.331708, 0, 0, 1, -0.0298246, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.441306, 0, 1, 0, -0.308161, 0, 0, 1, -0.0415981, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.449155, 0, 1, 0, -0.288539, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460929, 0, 1, 0, -0.264992, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437382, 0, 1, 0, -0.245369, 0, 0, 1, -0.0455226, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.100275, 0, 1, 0, 0.500286, 0, 0, 1, 0.0565144, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.103799, 0, 1, 0, 0.500286, 0, 0, 1, 0.0565145, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00176214, 0.0373707, 0.0219756)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.054943, 0.0039245)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0667165, 0.0039245)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0745655, 0.0039245)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.086339, 0.0039245)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0353205, -0.0117735)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.133433, -0.0431695)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.039245, 0.070641, 0.0039245)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0824145, -0.031396, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.105961, -0.0196225, 0.007849)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.125584, 0.00784898, -0.0039245)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0117735, 0.0196225, -0.007849)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.00784901, 0.015698, -0.0039245)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(0, 0.0196225, 0)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.00392452, 0.015698, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0510185, 0.031396, 0)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0196225, 0.00784901, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.015698, 0.00784901, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.015698, 0.00392449, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0510185, 0.0196225, 0.0039245)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.023547, 0.00392452, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0196225, 0.00392449, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_22
                                                objectName: "joint_22"
                                                position: Qt.vector3d(-0.054943, 0.00392452, 0.0039245)
                                                Node {
                                                    id: joint_23
                                                    objectName: "joint_23"
                                                    position: Qt.vector3d(-0.0196225, 0, 0)
                                                    Node {
                                                        id: joint_24
                                                        objectName: "joint_24"
                                                        position: Qt.vector3d(-0.0196225, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_25
                                                objectName: "joint_25"
                                                position: Qt.vector3d(-0.0510185, -0.0117735, 0.0039245)
                                                Node {
                                                    id: joint_26
                                                    objectName: "joint_26"
                                                    position: Qt.vector3d(-0.015698, -0.0039245, 0)
                                                    Node {
                                                        id: joint_27
                                                        objectName: "joint_27"
                                                        position: Qt.vector3d(-0.015698, 0, 0)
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
                                position: Qt.vector3d(0.039245, 0.070641, 0.0039245)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0824145, -0.031396, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.105962, -0.0196225, 0.007849)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.125584, 0.00784898, -0.0039245)
                                            Node {
                                                id: joint_32
                                                objectName: "joint_32"
                                                position: Qt.vector3d(0.0117735, 0.0196225, -0.007849)
                                                Node {
                                                    id: joint_33
                                                    objectName: "joint_33"
                                                    position: Qt.vector3d(0.00784901, 0.0196225, -0.0039245)
                                                    Node {
                                                        id: joint_34
                                                        objectName: "joint_34"
                                                        position: Qt.vector3d(0, 0.015698, 0)
                                                        Node {
                                                            id: joint_35
                                                            objectName: "joint_35"
                                                            position: Qt.vector3d(0.00392449, 0.015698, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_36
                                                objectName: "joint_36"
                                                position: Qt.vector3d(0.0510185, 0.031396, 0)
                                                Node {
                                                    id: joint_37
                                                    objectName: "joint_37"
                                                    position: Qt.vector3d(0.0196225, 0.00784901, 0)
                                                    Node {
                                                        id: joint_38
                                                        objectName: "joint_38"
                                                        position: Qt.vector3d(0.015698, 0.00784901, 0)
                                                        Node {
                                                            id: joint_39
                                                            objectName: "joint_39"
                                                            position: Qt.vector3d(0.015698, 0.00392449, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_40
                                                objectName: "joint_40"
                                                position: Qt.vector3d(0.0510185, 0.0196225, 0.0039245)
                                                Node {
                                                    id: joint_41
                                                    objectName: "joint_41"
                                                    position: Qt.vector3d(0.023547, 0.00392452, 0)
                                                    Node {
                                                        id: joint_42
                                                        objectName: "joint_42"
                                                        position: Qt.vector3d(0.0196225, 0.00392449, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_43
                                                objectName: "joint_43"
                                                position: Qt.vector3d(0.054943, 0.00392452, 0.0039245)
                                                Node {
                                                    id: joint_44
                                                    objectName: "joint_44"
                                                    position: Qt.vector3d(0.0196225, 0, 0)
                                                    Node {
                                                        id: joint_45
                                                        objectName: "joint_45"
                                                        position: Qt.vector3d(0.0196225, 0, 0)
                                                        Node {
                                                            id: joint_46
                                                            objectName: "joint_46"
                                                            position: Qt.vector3d(0.0117735, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_47
                                                objectName: "joint_47"
                                                position: Qt.vector3d(0.0510185, -0.0117735, 0.0039245)
                                                Node {
                                                    id: joint_48
                                                    objectName: "joint_48"
                                                    position: Qt.vector3d(0.015698, -0.0039245, 0)
                                                    Node {
                                                        id: joint_49
                                                        objectName: "joint_49"
                                                        position: Qt.vector3d(0.015698, 0, 0)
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
                    position: Qt.vector3d(-0.0588675, -0.0353205, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0117735, -0.239394, 0.015698)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.015698, -0.207999, 0.0039245)
                            Node {
                                id: joint_53
                                objectName: "joint_53"
                                position: Qt.vector3d(-0.015698, -0.054943, -0.0981125)
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0588675, -0.0353205, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0117735, -0.239394, 0.015698)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.015698, -0.207999, 0)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(0.015698, -0.054943, -0.094188)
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
                qtmesh_gen3d_1_1796177743403_mesh_mat_material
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
            target: joint_49
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.037478, -0.0457348, -0.156498)
            }
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0286951, -0.0342282, -0.103091)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_0.qad"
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
                value: Qt.quaternion(0.986329, 0.0369898, 0.0444576, 0.154305)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0120375, 0.0133463, 0.173602)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.033038, 0.0281442, 0.182171)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972775, 0.0853579, -0.145747, -0.158688)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.950694, 0.221626, 0.156726, 0.149997)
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
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_0.qad"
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
                value: Qt.quaternion(0.662937, -0.07385, 0.132871, 0.73308)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989555, 0.0557074, -0.0502933, 0.123079)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989237, 0.055943, -0.131742, 0.0304155)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.700789, -0.095661, -0.10083, -0.699698)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.976935, 0.0250113, 0.137566, -0.161393)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.980303, 0.0505235, 0.171195, -0.0845285)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.947204, 0.218927, -0.150992, -0.1791)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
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
                value: Qt.quaternion(0.959612, 0.10003, 0.152823, 0.213972)
            }
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975092, 0.060408, -0.202156, 0.0684034)
            }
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
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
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
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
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
            target: joint_49
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0374779, -0.0457348, -0.156498)
            }
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995514, -0.0124571, -0.00680567, -0.0935431)
            }
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0286951, -0.0342282, -0.103091)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_1.qad"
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
                value: Qt.quaternion(0.986329, 0.0369898, 0.0444575, 0.154305)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, -0.0120375, 0.0133464, 0.173602)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, 0.033038, 0.0281442, 0.182171)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972774, 0.085358, -0.145747, -0.158688)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.950694, 0.221626, 0.156726, 0.149997)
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
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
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
                value: Qt.quaternion(0.662938, -0.07385, 0.132871, 0.733079)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989555, 0.0557075, -0.0502933, 0.123079)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.700789, -0.095661, -0.10083, -0.699698)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.976935, 0.0250112, 0.137566, -0.161393)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.980303, 0.0505234, 0.171195, -0.0845286)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.947204, 0.218927, -0.150992, -0.1791)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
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
                value: Qt.quaternion(0.959612, 0.10003, 0.152823, 0.213972)
            }
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975092, 0.060408, -0.202156, 0.0684034)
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
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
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
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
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
            target: joint_49
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.037478, -0.0457349, -0.156498)
            }
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, 0.0286951, -0.0342282, -0.103091)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_2.qad"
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
                value: Qt.quaternion(0.986329, 0.0369897, 0.0444575, 0.154305)
            }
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
                value: Qt.quaternion(0.982309, 0.0330379, 0.0281442, 0.182171)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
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
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972775, 0.0853579, -0.145747, -0.158688)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.950694, 0.221626, 0.156726, 0.149997)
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
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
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
                value: Qt.quaternion(0.662937, -0.07385, 0.132871, 0.733079)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989555, 0.0557074, -0.0502933, 0.123079)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989237, 0.0559429, -0.131742, 0.0304155)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.700789, -0.095661, -0.10083, -0.699698)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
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
                value: Qt.quaternion(0.980303, 0.0505234, 0.171195, -0.0845284)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.947204, 0.218927, -0.150992, -0.1791)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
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
                value: Qt.quaternion(0.959612, 0.10003, 0.152823, 0.213972)
            }
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975092, 0.060408, -0.202156, 0.0684033)
            }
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
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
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
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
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
            target: joint_49
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0374779, -0.0457348, -0.156498)
            }
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_3.qad"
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
            target: joint_38
            property: "rotation"
            keyframeSource: "animations/joint_38_rotation_3.qad"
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
                value: Qt.quaternion(0.986329, 0.0369897, 0.0444575, 0.154305)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.972774, 0.0853579, -0.145747, -0.158688)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.950694, 0.221626, 0.156726, 0.149997)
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
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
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
                value: Qt.quaternion(0.662937, -0.0738499, 0.132871, 0.733079)
            }
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989555, 0.0557074, -0.0502933, 0.123079)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989237, 0.0559428, -0.131743, 0.0304154)
            }
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.700789, -0.095661, -0.10083, -0.699698)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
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
                value: Qt.quaternion(0.980303, 0.0505235, 0.171195, -0.0845285)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.947204, 0.218927, -0.150992, -0.1791)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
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
                value: Qt.quaternion(0.959612, 0.10003, 0.152823, 0.213972)
            }
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975648, 0.0694651, 0.207048, -0.0203988)
            }
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.975092, 0.0604081, -0.202156, 0.0684033)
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
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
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
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
    }
}
