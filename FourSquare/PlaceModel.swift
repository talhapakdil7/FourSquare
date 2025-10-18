//
//  PlaceModel.swift
//  FourSquare
//
//  Created by Talha Pakdil on 13.10.2025.
//

import Foundation
import UIKit


class PlaceModel {
    // 1️⃣ Paylaşılan tek örnek (static let)
    static let sharedinstance = PlaceModel()
    
    
    var placename = ""
    var placetype = ""
    var placeAtmosphere = ""
    var placeImage = UIImage()
    var  chosenLongtitude = ""
    var  chosenLatitude = ""
    var chosenplaceID = ""
    
    // 2️⃣ Dışarıdan init edilmesini engelle
    private init() { }
    
   
}
