//
//  Quiz.swift
//  ContactsApp
//
//  Created by Arseniy on 2/16/26.
//

import Foundation

struct Quiz {
    let questions: [Question]
}

extension Quiz {
    static var quizMock = Quiz(
        questions: Question.mockQuestions
    )
}
