import QtQuick
import QtQuick3D

Node {
    id: node
    // --- game runtime API (added by scripts/import-runtime.py) ---
    property string clip: "Idle"
    readonly property var clips: []
    signal clipFinished(string name)

    // Resources
    property url textureData: "maps/textureData.jpg"
    property url textureData6: "maps/textureData6.jpg"
    property url textureData8: "maps/textureData8.jpg"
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
        source: node.textureData6
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData8
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1796328422888_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1796328422888_mesh_mat"
        baseColorMap: _0_texture
        metalnessMap: _1_texture
        roughnessMap: _1_texture
        metalness: 1
        roughness: 1
        normalMap: _2_texture
        alphaMode: PrincipledMaterial.Opaque
    }

    // Nodes:
    Model {
        id: qtmesh_gen3d_1_1796328422888
        objectName: "qtmesh_gen3d_1_1796328422888"
        source: "meshes/qtmesh_gen3d_1_1796328422888_mesh.mesh"
        materials: [
            qtmesh_gen3d_1_1796328422888_mesh_mat_material,
            qtmesh_gen3d_1_1796328422888_mesh_mat_material,
            qtmesh_gen3d_1_1796328422888_mesh_mat_material
        ]
    }

    // Animations:
}
