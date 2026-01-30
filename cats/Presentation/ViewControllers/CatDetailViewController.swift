//
//  CatDetailViewController.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation
import UIKit

class CatDetailViewController: UIViewController {
    
    @IBOutlet weak var catDetailTitle: UILabel!
    @IBOutlet weak var temperament: UILabel!
    @IBOutlet weak var lifeSpan: UILabel!
    @IBOutlet weak var origin: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var imageViewBack: UIImageView!
    @IBOutlet weak var imageViewFront: UIImageView!
    @IBOutlet weak var stackViewCatInfo: UIStackView!
    
    private var cat: Cat!
    
    func configure(cat: Cat) {
        self.cat = cat
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    @IBAction func goBack(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    private func setupUI() {
        guard let cat = cat else { return }
        
        catDetailTitle.text = cat.name
        temperament.text = cat.temperament
        lifeSpan.text = cat.lifeSpan
        origin.text = cat.origin
        descriptionLabel.text = cat.description
        
        if let imageUrl = cat.image?.url {
            imageViewBack.loadFrom(urlString: imageUrl)
            imageViewFront.loadFrom(urlString: imageUrl)
        }
        
        setupStatistics()
    }
    
    private func setupStatistics() {
        stackViewCatInfo.arrangedSubviews.forEach { $0.removeFromSuperview() }
        cat.statistics.forEach { statistic in
            addStatisticView(title: statistic.title, points: statistic.points)
        }
    }
    
    private func addStatisticView(title: String, points: Int) {
        guard let statisticView = Bundle.main.loadNibNamed("CatStatisticsView", owner: self, options: nil)?.first as? CatStatisticsView else {
            return
        }
        
        statisticView.statisticTitle.text = title
        configureStatisticImages(view: statisticView, points: points)
        stackViewCatInfo.addArrangedSubview(statisticView)
    }
    
    private func configureStatisticImages(view: CatStatisticsView, points: Int) {
        let activeColor = UIColor(named: "ActiveStatistic") ?? .systemBlue
        let inactiveColor = UIColor(named: "UnActiveStatistic") ?? .systemGray
        
        let images = [view.image1, view.image2, view.image3, view.image4, view.image5]
        
        for (index, imageView) in images.enumerated() {
            imageView?.backgroundColor = index < points ? activeColor : inactiveColor
        }
    }
}
