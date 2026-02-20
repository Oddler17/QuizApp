//
//  ContactsAppApp.swift
//  ContactsApp
//
//  Created by Arseniy on 2/16/26.
//

import SwiftUI

@main
struct ContactsAppApp: App {
    var body: some Scene {
        WindowGroup {
            QuizAppView(
                viewModel: DefaultQuizViewModel()
            )
        }
    }
}
