//
//  CatDTO.swift
//  cats
//
//  Created by Christians Bonilla on 29/01/26.
//

import Foundation

struct CatDTO: Codable {
    let weight: WeightDTO?
    let id: String?
    let name: String?
    let cfaUrl: String?
    let vetstreetUrl: String?
    let vcahospitalsUrl: String?
    let temperament: String?
    let origin: String?
    let countryCodes: String?
    let countryCode: String?
    let description: String?
    let lifeSpan: String?
    let indoor: Int?
    let lap: Int?
    let altNames: String?
    let adaptability: Int?
    let affectionLevel: Int?
    let childFriendly: Int?
    let dogFriendly: Int?
    let energyLevel: Int?
    let grooming: Int?
    let healthIssues: Int?
    let intelligence: Int?
    let sheddingLevel: Int?
    let socialNeeds: Int?
    let strangerFriendly: Int?
    let vocalisation: Int?
    let experimental: Int?
    let hairless: Int?
    let natural: Int?
    let rare: Int?
    let rex: Int?
    let suppressedTail: Int?
    let shortLegs: Int?
    let wikipediaUrl: String?
    let hypoallergenic: Int?
    let referenceImageId: String?
    let image: ImageDTO?

    enum CodingKeys: String, CodingKey {
        case weight, id, name
        case cfaUrl = "cfa_url"
        case vetstreetUrl = "vetstreet_url"
        case vcahospitalsUrl = "vcahospitals_url"
        case temperament, origin
        case countryCodes = "country_codes"
        case countryCode = "country_code"
        case description
        case lifeSpan = "life_span"
        case indoor, lap
        case altNames = "alt_names"
        case adaptability
        case affectionLevel = "affection_level"
        case childFriendly = "child_friendly"
        case dogFriendly = "dog_friendly"
        case energyLevel = "energy_level"
        case grooming
        case healthIssues = "health_issues"
        case intelligence
        case sheddingLevel = "shedding_level"
        case socialNeeds = "social_needs"
        case strangerFriendly = "stranger_friendly"
        case vocalisation, experimental, hairless, natural, rare, rex
        case suppressedTail = "suppressed_tail"
        case shortLegs = "short_legs"
        case wikipediaUrl = "wikipedia_url"
        case hypoallergenic
        case referenceImageId = "reference_image_id"
        case image
    }
}

struct ImageDTO: Codable {
    let id: String?
    let width: Int?
    let height: Int?
    let url: String?
}

struct WeightDTO: Codable {
    let imperial: String?
    let metric: String?
}

extension CatDTO {
    func toDomain() -> Cat? {
        guard let id = id,
              let name = name,
              let temperament = temperament,
              let origin = origin,
              let description = description,
              let lifeSpan = lifeSpan,
              let weight = weight,
              let adaptability = adaptability,
              let affectionLevel = affectionLevel,
              let childFriendly = childFriendly,
              let dogFriendly = dogFriendly,
              let energyLevel = energyLevel,
              let grooming = grooming,
              let healthIssues = healthIssues,
              let intelligence = intelligence,
              let sheddingLevel = sheddingLevel,
              let socialNeeds = socialNeeds,
              let strangerFriendly = strangerFriendly,
              let vocalisation = vocalisation else {
            return nil
        }

        let imageDomain: CatImage? = {
            if let image = image?.toDomain() {
                return image
            }

            if let refId = referenceImageId {
                return CatImage(
                    id: refId,
                    width: 0,
                    height: 0,
                    url: "https://cdn2.thecatapi.com/images/\(refId).jpg"
                )
            }

            return nil
        }()

        return Cat(
            id: id,
            name: name,
            temperament: temperament,
            origin: origin,
            description: description,
            lifeSpan: lifeSpan,
            image: imageDomain,
            weight: weight.toDomain(),
            adaptability: adaptability,
            affectionLevel: affectionLevel,
            childFriendly: childFriendly,
            dogFriendly: dogFriendly,
            energyLevel: energyLevel,
            grooming: grooming,
            healthIssues: healthIssues,
            intelligence: intelligence,
            sheddingLevel: sheddingLevel,
            socialNeeds: socialNeeds,
            strangerFriendly: strangerFriendly,
            vocalisation: vocalisation,
            cfaUrl: cfaUrl,
            vetstreetUrl: vetstreetUrl,
            vcahospitalsUrl: vcahospitalsUrl,
            wikipediaUrl: wikipediaUrl,
            countryCodes: countryCodes,
            countryCode: countryCode,
            indoor: indoor,
            lap: lap,
            altNames: altNames,
            experimental: experimental,
            hairless: hairless,
            natural: natural,
            rare: rare,
            rex: rex,
            suppressedTail: suppressedTail,
            shortLegs: shortLegs,
            hypoallergenic: hypoallergenic,
            referenceImageId: referenceImageId,
            isLiked: nil
        )
    }
}

extension ImageDTO {
    func toDomain() -> CatImage? {
        guard let id = id,
              let width = width,
              let height = height,
              let url = url else {
            return nil
        }

        return CatImage(
            id: id,
            width: width,
            height: height,
            url: url
        )
    }
}

extension WeightDTO {
    func toDomain() -> Weight {
        Weight(
            imperial: imperial ?? "",
            metric: metric ?? ""
        )
    }
}
