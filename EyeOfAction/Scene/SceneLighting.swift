import SceneKit
import UIKit

enum SceneLighting {
    /// Adds a three-point light setup to the scene for clear form readability.
    static func setup(in scene: SCNScene) {
        // Ambient — fills in shadow areas so the figure is never pure black
        let ambientNode = SCNNode()
        ambientNode.light = SCNLight()
        ambientNode.light?.type = .ambient
        ambientNode.light?.intensity = 350
        ambientNode.light?.color = UIColor.white
        scene.rootNode.addChildNode(ambientNode)

        // Key light — primary directional light from upper-left
        let keyNode = SCNNode()
        keyNode.light = SCNLight()
        keyNode.light?.type = .directional
        keyNode.light?.intensity = 900
        keyNode.light?.castsShadow = true
        keyNode.light?.shadowMode = .deferred
        keyNode.light?.shadowSampleCount = 4
        keyNode.light?.shadowRadius = 3
        keyNode.position = SCNVector3(-3, 5, 3)
        keyNode.look(at: SCNVector3(0, 1, 0))
        scene.rootNode.addChildNode(keyNode)

        // Fill light — softer, from the right, reduces harsh shadows
        let fillNode = SCNNode()
        fillNode.light = SCNLight()
        fillNode.light?.type = .directional
        fillNode.light?.intensity = 280
        fillNode.position = SCNVector3(4, 3, -1)
        fillNode.look(at: SCNVector3(0, 1, 0))
        scene.rootNode.addChildNode(fillNode)
    }
}
