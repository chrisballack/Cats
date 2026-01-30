//
//  Extension+UIImageView.swift
//  Chistes
//
//  Created by Christians Bonilla on 29/01/26.
//

import UIKit

private let imageCache = NSCache<NSString, UIImage>()

extension UIImageView {
    private static var currentURLKey: Void?
    
    private var currentURL: String? {
        get {
            objc_getAssociatedObject(self, &Self.currentURLKey) as? String
        }
        set {
            objc_setAssociatedObject(self, &Self.currentURLKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
    
    func loadFrom(
        urlString: String,
        placeholder: UIImage? = UIImage(named: "placeHolderImage")
    ) {
        
        self.image = placeholder
        self.currentURL = urlString
        
        guard let url = URL(string: urlString) else { return }
        let cacheKey = NSString(string: urlString)
        
        if let cachedImage = imageCache.object(forKey: cacheKey) {
            self.image = cachedImage
            return
        }
        
        Task.detached { @MainActor [weak self] in
            guard let self else { return }
            
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                guard let image = UIImage(data: data) else { return }
                
                imageCache.setObject(image, forKey: cacheKey)
                guard self.currentURL == urlString else { return }
                self.image = image
                
            } catch {
                print("Error loading image:", error.localizedDescription)
            }
        }
    }
}
