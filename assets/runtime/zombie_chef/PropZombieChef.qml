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
        id: qtmesh_gen3d_1_1796190326015_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796190326015_mesh_mat"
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
            joint_42,
            joint_43,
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
            joint_21,
            joint_24,
            joint_28,
            joint_36,
            joint_40,
            joint_44,
            joint_48,
            joint_52,
            joint_57,
            joint_62,
            head,
            joint_14,
            joint_18,
            joint_22,
            joint_25,
            joint_29,
            joint_37,
            joint_41,
            joint_45,
            joint_49,
            joint_53,
            joint_58,
            joint_63
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, 0.0254913, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.025515, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.0843685, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.154993, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.233464, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0293526, 0, 1, 0, -0.221693, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.088206, 0, 1, 0, -0.190305, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.198066, 0, 1, 0, -0.170687, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.327543, 0, 1, 0, -0.170687, 0, 0, 1, 0.00921579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.343238, 0, 1, 0, -0.186381, 0, 0, 1, 0.0131393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.355008, 0, 1, 0, -0.198152, 0, 0, 1, 0.0170629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.382473, 0, 1, 0, -0.190305, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398167, 0, 1, 0, -0.194228, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.382473, 0, 1, 0, -0.178534, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.402091, 0, 1, 0, -0.178534, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.382473, 0, 1, 0, -0.166763, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.37855, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.394244, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0334244, 0, 1, 0, -0.221693, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0922779, 0, 1, 0, -0.190305, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.202138, 0, 1, 0, -0.170687, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.331615, 0, 1, 0, -0.170687, 0, 0, 1, 0.00921579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.347309, 0, 1, 0, -0.186381, 0, 0, 1, 0.0131393, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.35908, 0, 1, 0, -0.198152, 0, 0, 1, 0.0170629, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.386545, 0, 1, 0, -0.190305, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.402239, 0, 1, 0, -0.194228, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.386545, 0, 1, 0, -0.178534, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.406163, 0, 1, 0, -0.178534, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.386545, 0, 1, 0, -0.166763, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.402239, 0, 1, 0, -0.16284, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382621, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.398316, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0489704, 0, 1, 0, 0.0529562, 0, 0, 1, -0.0025549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.060741, 0, 1, 0, 0.249134, 0, 0, 1, -0.0221727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0803589, 0, 1, 0, 0.437465, 0, 0, 1, -0.0339434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0530423, 0, 1, 0, 0.0529562, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0648129, 0, 1, 0, 0.249134, 0, 0, 1, -0.0221727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0844307, 0, 1, 0, 0.437465, 0, 0, 1, -0.0339434, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.272699, 0, 0, 1, -0.0025549, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.362855, 0, 1, 0, -0.213846, 0, 0, 1, 0.0209865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413862, 0, 1, 0, -0.194228, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417785, 0, 1, 0, -0.178534, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398167, 0, 1, 0, -0.16284, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.406015, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.366927, 0, 1, 0, -0.213846, 0, 0, 1, 0.0209865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417934, 0, 1, 0, -0.194228, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421857, 0, 1, 0, -0.178534, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417934, 0, 1, 0, -0.16284, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.410086, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0842824, 0, 1, 0, 0.492395, 0, 0, 1, 0.0602221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0883543, 0, 1, 0, 0.492395, 0, 0, 1, 0.0602221, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00203594, 0, 1, 0, -0.453183, 0, 0, 1, -0.0417905, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.370702, 0, 1, 0, -0.221693, 0, 0, 1, 0.0209865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.425632, 0, 1, 0, -0.198152, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433479, 0, 1, 0, -0.178534, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413862, 0, 1, 0, -0.158916, 0, 0, 1, 0.00136866, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.417785, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.374774, 0, 1, 0, -0.221693, 0, 0, 1, 0.0209865, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429704, 0, 1, 0, -0.198152, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437551, 0, 1, 0, -0.178534, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.433628, 0, 1, 0, -0.158916, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421857, 0, 1, 0, -0.151069, 0, 0, 1, 0.00529222, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0842824, 0, 1, 0, 0.488472, 0, 0, 1, 0.0916106, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0883543, 0, 1, 0, 0.488472, 0, 0, 1, 0.0916106, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00203594, -0.0254913, -0.00136866)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0510063, -0.00392356)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0588534, 0)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0706241, 0.00392356)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0784712, 0)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0392356, 0.00392356)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.180484, 0.0392356)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0313885, 0.0667006, 0)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0588534, -0.0313885, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.10986, -0.0196178, 0)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.129478, 0, -0.00784712)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0156942, 0.0156942, -0.00392356)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0117707, 0.0117707, -0.00392356)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.00784713, 0.0156942, -0.00392356)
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
                                                position: Qt.vector3d(-0.0549299, 0.0196178, 0.00392356)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0156943, 0.00392357, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0156942, 0, 0)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(-0.0117707, 0.00392357, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0549299, 0.00784713, 0.00784712)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0196178, 0, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0156942, 0, 0)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                            position: Qt.vector3d(-0.0156943, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(-0.0549299, -0.00392357, 0.00784712)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(-0.0156943, -0.00392355, 0)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(-0.0156942, -0.00392357, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0510063, -0.0196178, 0.00392356)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0156943, 0, 0)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0117707, 0, 0)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                            position: Qt.vector3d(-0.0117707, 0, 0)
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
                                position: Qt.vector3d(0.0313885, 0.0667006, 0)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0588534, -0.0313885, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.10986, -0.0196178, 0)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.129478, 0, -0.00784712)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(0.0156943, 0.0156942, -0.00392356)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(0.0117707, 0.0117707, -0.00392356)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(0.00784713, 0.0156942, -0.00392356)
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
                                                position: Qt.vector3d(0.0549299, 0.0196178, 0.00392356)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(0.0156943, 0.00392357, 0)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(0.0156942, 0, 0)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                            position: Qt.vector3d(0.0117707, 0.00392357, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0549299, 0.00784713, 0.00392356)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0196178, 0, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0156943, 0, 0)
                                                        Node {
                                                            id: joint_45
                                                            objectName: "joint_45"
                                                            position: Qt.vector3d(0.0156943, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0549299, -0.00392357, 0.00392356)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.0156943, -0.00392355, 0)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0156942, 0, 0)
                                                        Node {
                                                            id: joint_49
                                                            objectName: "joint_49"
                                                            position: Qt.vector3d(0.0156943, -0.00392357, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_50
                                                objectName: "joint_50"
                                                position: Qt.vector3d(0.0510063, -0.0196178, 0.00392356)
                                                Node {
                                                    id: joint_51
                                                    objectName: "joint_51"
                                                    position: Qt.vector3d(0.0156943, 0, 0)
                                                    Node {
                                                        id: joint_52
                                                        objectName: "joint_52"
                                                        position: Qt.vector3d(0.0117707, 0, 0)
                                                        Node {
                                                            id: joint_53
                                                            objectName: "joint_53"
                                                            position: Qt.vector3d(0.0117707, 0, 0)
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
                    position: Qt.vector3d(-0.0510063, -0.0274649, 0.00392356)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0117707, -0.196178, 0.0196178)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0196178, -0.188331, 0.0117707)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(-0.00392356, -0.0549299, -0.0941655)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(0, 0.00392357, -0.0313885)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.0510063, -0.0274649, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0117707, -0.196178, 0.0235414)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0196178, -0.188331, 0.0117707)
                            Node {
                                id: joint_62
                                objectName: "joint_62"
                                position: Qt.vector3d(0.00392357, -0.0549299, -0.0941655)
                                Node {
                                    id: joint_63
                                    objectName: "joint_63"
                                    position: Qt.vector3d(0, 0.00392357, -0.0313885)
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
                qtmesh_gen3d_1_1796190326015_mesh_mat_material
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0372288, -0.017628, -0.162146)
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078471, 0.00784713, 0)
            }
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
                value: Qt.quaternion(0.986329, 0.0372327, 0.0165202, 0.159674)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968262, 0.19109, 0.0997197, 0.126526)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_0.qad"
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
                value: Qt.quaternion(0.985407, -0.0271652, -0.066462, 0.154333)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963029, 0.192411, -0.096002, -0.162285)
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
                value: Qt.quaternion(0.725528, -0.243468, 0.0408309, 0.64239)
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
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989125, -0.0220506, 0.0434686, -0.138766)
            }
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
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.0078471, 0.00784713, 0)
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
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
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
            keyframeSource: "animations/joint_45_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078471, 0.00784713, 0)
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
                value: Qt.quaternion(0.986329, 0.0372327, 0.0165202, 0.159674)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968262, 0.19109, 0.0997198, 0.126526)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_1.qad"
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
                value: Qt.quaternion(0.985407, -0.0271651, -0.066462, 0.154334)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963029, 0.192411, -0.0960019, -0.162285)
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
                value: Qt.quaternion(0.725528, -0.243468, 0.0408309, 0.64239)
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
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989125, -0.0220506, 0.0434685, -0.138766)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981253, -0.0197454, -0.0286024, 0.189562)
            }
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
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.0078471, 0.00784713, 0)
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
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.98186, -0.0169282, 0.0760431, -0.172862)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0372289, -0.017628, -0.162145)
            }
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078471, 0.00784713, 0)
            }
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
                value: Qt.quaternion(0.986329, 0.0372326, 0.0165202, 0.159674)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968262, 0.19109, 0.0997197, 0.126526)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_2.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985407, -0.0271651, -0.0664621, 0.154334)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963029, 0.192411, -0.0960019, -0.162285)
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
                value: Qt.quaternion(0.725528, -0.243468, 0.0408309, 0.64239)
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
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989125, -0.0220506, 0.0434685, -0.138766)
            }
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
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.0078471, 0.00784713, 0)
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
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, 0.0372291, -0.017628, -0.162145)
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
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(0.0078471, 0.00784713, 0)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, 0.0372326, 0.0165201, 0.159674)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968262, 0.19109, 0.0997197, 0.126526)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_3.qad"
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
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985407, -0.0271651, -0.0664621, 0.154334)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993932, -0.0216325, 0.0216485, 0.10565)
            }
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963029, 0.192411, -0.0960019, -0.162284)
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
                value: Qt.quaternion(0.725528, -0.243468, 0.0408309, 0.64239)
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
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.981253, -0.0197455, -0.0286025, 0.189562)
            }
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
            target: joint_14
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.0078471, 0.00784713, 0)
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
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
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
