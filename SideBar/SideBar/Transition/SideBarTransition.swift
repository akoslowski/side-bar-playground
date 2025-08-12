import UIKit

public class SideBarTransition: NSObject, UIViewControllerTransitioningDelegate, UIGestureRecognizerDelegate {

    private let presentTransition = SideBarPresentTransition()
    private let dismissTransition = SideBarDismissTransition()
    private var showSideBar: (() -> Void)?

    private weak var presentedViewController: UIViewController?

    public func presentationController(
        forPresented presented: UIViewController,
        presenting: UIViewController?,
        source: UIViewController
    ) -> UIPresentationController? {

        presentedViewController = presented

        return SideBarPresentationController(
            presentedViewController: presented,
            presenting: presenting,
            dismissTransition: dismissTransition
        )
    }

    public func animationController(
        forPresented presented: UIViewController,
        presenting: UIViewController,
        source: UIViewController
    ) -> UIViewControllerAnimatedTransitioning? {
        presentTransition
    }

    public func interactionControllerForPresentation(using animator: UIViewControllerAnimatedTransitioning)
        -> UIViewControllerInteractiveTransitioning?
    {
        presentTransition
    }

    public func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        dismissTransition
    }

    public func interactionControllerForDismissal(using animator: UIViewControllerAnimatedTransitioning)
        -> UIViewControllerInteractiveTransitioning?
    {
        dismissTransition
    }
}
