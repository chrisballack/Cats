//
//  LoadingViewController.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import UIKit
import Lottie

class LoadingViewController: UIView {
    
    @IBOutlet var Vista: UIView!
    @IBOutlet var LoadingView: LottieAnimationView!
    
}

var loadingView = LoadingViewController()

func showLoadingView(vista: UIViewController) {
    
    loadingView = (Bundle.main.loadNibNamed("LoadingView", owner: vista, options: nil)?.first as? LoadingViewController)!
    vista.view.addSubview((loadingView))
    
    loadingView.frame = CGRect(x: vista.view.center.x - (vista.view.frame.width/2), y: vista.view.center.y - (vista.view.frame.height/2), width: vista.view.frame.width, height: vista.view.frame.height)
    
    loadingView.LoadingView.backgroundColor = UIColor.clear
    loadingView.LoadingView.animation = LottieAnimation.named("CatLoader", subdirectory: "Animaciones")
    loadingView.LoadingView.contentMode = .scaleAspectFit
    loadingView.LoadingView.loopMode = .loop
    loadingView.LoadingView.play()
    loadingView.isHidden = false
    
}

func HideLoadingView(vista: UIViewController) {
    
    DispatchQueue.main.async {
        
        loadingView.isHidden = true
        loadingView.removeFromSuperview()
    }
    
}
