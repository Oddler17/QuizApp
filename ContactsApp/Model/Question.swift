//
//  Question.swift
//  ContactsApp
//
//  Created by Arseniy on 2/16/26.
//

import Foundation

struct Question: Identifiable {
    let id = UUID()
    let prompt: String
    let choices: [String]
    let correctAnswer: String
}

extension Question {
    static let mockQuestions: [Question] = [
        Question(
            prompt: "What is the main function of a ViewModel in MVVM architecture?",
            choices: [
                "Handeling UI rendering directly",
                "Manage data and business logic for the view",
                "Store user preferencies",
                "Perform network request directly"
            ],
            correctAnswer: "Manage data and business logic for the view"
        ),
        Question(
            prompt: "What is the primary language for IOS development?",
            choices: [
                "Python",
                "Java",
                "Swift",
                "Kotlin"
            ],
            correctAnswer: "Swift"
        ),
        Question(
            prompt: "Whicj lifecycle method is called when SwiftUI view appears on the screen?",
            choices: [
                "onAppear",
                "onTapGesture",
                "onDisappear",
                "viewDidLoad"
            ],
            correctAnswer: "onAppear"
        ),
        Question(
            prompt: "Which tool is used to design user interface for IOS apps?",
            choices: [
                "XCode",
                "Android Studio",
                "IntelliJ IDEA",
                "Eclipse"
            ],
            correctAnswer: "XCode"
        ),
        Question(
            prompt: "Which keyword is used to define a constant in Swift?",
            choices: [
                "let",
                "var",
                "const",
                "immutable"
            ],
            correctAnswer: "let"
        ),
        Question(
            prompt: "What does the `@State` property wrapper in SwiftUI do?",
            choices: [
                "Manages the state of an ObservableObject",
                "Marks a variable as immutable",
                "Allows the view to own and react to changes in a variable's value",
                "Updates the view's layout when the screen rotates"
            ],
            correctAnswer: "Allows the view to own and react to changes in a variable's value"
        )
    ]
}
