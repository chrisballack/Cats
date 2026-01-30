//
//  Cat.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

struct Cat {
    let id: String
    let name: String
    let temperament: String
    let origin: String
    let description: String
    let lifeSpan: String
    let image: CatImage?
    let weight: Weight
    let adaptability: Int
    let affectionLevel: Int
    let childFriendly: Int
    let dogFriendly: Int
    let energyLevel: Int
    let grooming: Int
    let healthIssues: Int
    let intelligence: Int
    let sheddingLevel: Int
    let socialNeeds: Int
    let strangerFriendly: Int
    let vocalisation: Int
    let cfaUrl: String?
    let vetstreetUrl: String?
    let vcahospitalsUrl: String?
    let wikipediaUrl: String?
    let countryCodes: String?
    let countryCode: String?
    let indoor: Int?
    let lap: Int?
    let altNames: String?
    let experimental: Int?
    let hairless: Int?
    let natural: Int?
    let rare: Int?
    let rex: Int?
    let suppressedTail: Int?
    let shortLegs: Int?
    let hypoallergenic: Int?
    let referenceImageId: String?
    var isLiked: Bool?
}
struct CatImage {
    let id: String
    let width: Int
    let height: Int
    let url: String
}
struct Weight {
    let imperial: String
    let metric: String
}

struct CatStatistic {
    let title: String
    let points: Int
}

extension Cat {
    var statistics: [CatStatistic] {
        return [
            CatStatistic(title: "Adaptability:", points: adaptability),
            CatStatistic(title: "Affection level:", points: affectionLevel),
            CatStatistic(title: "Child friendly:", points: childFriendly),
            CatStatistic(title: "Dog friendly:", points: dogFriendly),
            CatStatistic(title: "Energy level:", points: energyLevel),
            CatStatistic(title: "Grooming:", points: grooming),
            CatStatistic(title: "Health issues:", points: healthIssues),
            CatStatistic(title: "Intelligence:", points: intelligence),
            CatStatistic(title: "Shedding level:", points: sheddingLevel),
            CatStatistic(title: "Social needs:", points: socialNeeds),
            CatStatistic(title: "Stranger friendly:", points: strangerFriendly),
            CatStatistic(title: "Vocalisation:", points: vocalisation)
        ]
    }
}
