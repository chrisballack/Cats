//
//  CatCells.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation
import UIKit

class CatsCell: UITableViewCell {
    
    @IBOutlet weak var cellTitle: UILabel!
    @IBOutlet weak var dislikeImage: UIImageView!
    @IBOutlet weak var likeImage: UIImageView!
    @IBOutlet weak var backView: UIViewX!
    @IBOutlet weak var imageViewBack: UIImageView!
    @IBOutlet weak var catImageView: UIImageView!
    @IBOutlet weak var likeButton: UIButton!
    @IBOutlet weak var dislikeButton: UIButton!
    @IBOutlet weak var heightLike: NSLayoutConstraint!
    @IBOutlet weak var heightDisLike: NSLayoutConstraint!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        catImageView.image = nil
        imageViewBack.image = nil
        cellTitle.text = nil
        likeImage.image = UIImage(named: "like")
        dislikeImage.image = UIImage(named: "Dislike")
    }
}

class LikeDisLikeCell: UITableViewCell {
    
    @IBOutlet weak var name: UILabel!
    @IBOutlet weak var time: UILabel!
    @IBOutlet weak var likeImage: UIImageView!
    @IBOutlet weak var imageViewBack: UIImageView!
    @IBOutlet weak var catImageView: UIImageView!
    
    override func prepareForReuse() {
        super.prepareForReuse()
        name.text = nil
        time.text = nil
        likeImage.image = nil
    }
}
