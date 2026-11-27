//
//  RecipeWidgetBundle.swift
//  RecipeWidget
//
//  Created by Bartłomiej Kędzierski on 13/02/2025.
//

import WidgetKit
import SwiftUI

@main
struct RecipeWidgetBundle: WidgetBundle {
    var body: some Widget {
        TimerWidgetLiveActivity()
        RecipeWidget()
    }
}
