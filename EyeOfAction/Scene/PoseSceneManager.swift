import SceneKit
import UIKit

/// Manages the SCNScene used in the practice screen.
/// Loads pose models into the scene and falls back to a placeholder figure
/// when a real model file is not yet available.
final class PoseSceneManager: ObservableObject {
    let scene: SCNScene
    private var figureNode: SCNNode?

    init() {
        scene = SCNScene()
        scene.background.contents = UIColor.black
        SceneLighting.setup(in: scene)
    }

    /// Replace the current figure with the one for the given pose.
    func loadPose(_ pose: Pose) {
        figureNode?.removeFromParentNode()

        let extensions = ["dae", "obj", "scn"]
        var loaded: SCNScene?

        for ext in extensions {
            if let s = SCNScene(named: "Models/\(pose.filename).\(ext)") {
                loaded = s
                break
            }
        }

        if let loaded {
            let container = SCNNode()
            for child in loaded.rootNode.childNodes {
                container.addChildNode(child.clone())
            }
            centerAndScale(container)
            scene.rootNode.addChildNode(container)
            figureNode = container
        } else {
            let placeholder = makePlaceholderFigure()
            scene.rootNode.addChildNode(placeholder)
            figureNode = placeholder
        }
    }

    // MARK: - Private

    private func centerAndScale(_ node: SCNNode, targetHeight: Float = 2.0) {
        let (minBound, maxBound) = node.boundingBox
        let height = maxBound.y - minBound.y
        guard height > 0.001 else { return }
        let scale = targetHeight / height
        node.scale = SCNVector3(scale, scale, scale)
        node.position = SCNVector3(
            -(minBound.x + maxBound.x) / 2 * scale,
            -minBound.y * scale,   // feet at y = 0
            -(minBound.z + maxBound.z) / 2 * scale
        )
    }

    /// Simple humanoid placeholder shown while real DAE assets are not yet added.
    private func makePlaceholderFigure() -> SCNNode {
        let root = SCNNode()
        let material = SCNMaterial()
        material.diffuse.contents = UIColor.systemGray2
        material.lightingModel = .blinn

        func part(_ geo: SCNGeometry, at pos: SCNVector3, rotation: SCNVector3 = .init()) -> SCNNode {
            geo.materials = [material]
            let n = SCNNode(geometry: geo)
            n.position = pos
            n.eulerAngles = rotation
            root.addChildNode(n)
            return n
        }

        // Head
        part(SCNSphere(radius: 0.13),
             at: SCNVector3(0, 1.76, 0))

        // Neck
        part(SCNCylinder(radius: 0.06, height: 0.14),
             at: SCNVector3(0, 1.58, 0))

        // Torso
        part(SCNCylinder(radius: 0.17, height: 0.56),
             at: SCNVector3(0, 1.22, 0))

        // Hips
        part(SCNCylinder(radius: 0.19, height: 0.34),
             at: SCNVector3(0, 0.79, 0))

        // Left leg (upper + lower)
        part(SCNCylinder(radius: 0.075, height: 0.50),
             at: SCNVector3(-0.13, 0.46, 0))
        part(SCNCylinder(radius: 0.065, height: 0.46),
             at: SCNVector3(-0.13, 0.08, 0))

        // Right leg
        part(SCNCylinder(radius: 0.075, height: 0.50),
             at: SCNVector3( 0.13, 0.46, 0))
        part(SCNCylinder(radius: 0.065, height: 0.46),
             at: SCNVector3( 0.13, 0.08, 0))

        // Left arm (horizontal)
        part(SCNCylinder(radius: 0.062, height: 0.52),
             at: SCNVector3(-0.46, 1.30, 0),
             rotation: SCNVector3(0, 0, .pi / 2))

        // Right arm
        part(SCNCylinder(radius: 0.062, height: 0.52),
             at: SCNVector3( 0.46, 1.30, 0),
             rotation: SCNVector3(0, 0, .pi / 2))

        return root
    }
}
