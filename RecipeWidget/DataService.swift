//
//  DataService.swift
//  SwiftStudent
//
//  Created by Bartłomiej Kędzierski on 13/02/2025.
//

import Foundation
import SwiftUI

struct DataService {
    @AppStorage("InsulineRecipe", store: UserDefaults(suiteName: "group.com.example.ShoppingList"))
    private var ShoppingList = 0
    func log() {
        ShoppingList = 1
    }
    func progress() -> Int {
        return ShoppingList
    }
}
