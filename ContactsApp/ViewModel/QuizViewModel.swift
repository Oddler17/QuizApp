//
//  QuizViewModel.swift
//  ContactsApp
//
//  Created by Arseniy on 2/16/26.
//

import Foundation

@Observable
class DefaultQuizViewModel: QuizViewModel {
    private let quiz = Quiz.quizMock
    
    var currentQuestionIndex: Int = 0
    var showScore = false
    var score: Int = 0
    var currentQuestion: Question
    var questionsCount: Int
    var selectedAnswer: String?
    
    private var correctAnswersNumber = 0
    
    init() {
        self.questionsCount = quiz.questions.count
        self.currentQuestion = quiz.questions[0]
    }
    
    func updateAnswer(answer: String?) {
        selectedAnswer = selectedAnswer == answer ? nil : answer
    }
    
    func onSubmit() {
        if selectedAnswer == currentQuestion.correctAnswer {
            correctAnswersNumber += 1
        }
        
        if currentQuestionIndex < questionsCount - 1 {
            currentQuestionIndex += 1
            currentQuestion = quiz.questions[currentQuestionIndex]
            selectedAnswer = nil
        } else {
            calculateScore()
            showScore.toggle()
        }
    }
    
    func restart() {
        showScore = false
        score = 0
        selectedAnswer = nil
        currentQuestionIndex = 0
        currentQuestion = quiz.questions[0]
    }
    
    private func calculateScore() {
        score = Int(Double(correctAnswersNumber) / Double(questionsCount) * 100)
    }
}
