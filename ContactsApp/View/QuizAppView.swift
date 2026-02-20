//
//  ContentView.swift
//  ContactsApp
//
//  Created by Arseniy on 2/16/26.
//

import SwiftUI

protocol QuizViewModel {
    var currentQuestion: Question { get }
    var currentQuestionIndex: Int { get }
    var questionsCount: Int { get }
    var showScore: Bool { get }
    var score: Int { get }
    var selectedAnswer: String? { get }
    
    func onSubmit()
    func updateAnswer(answer: String?)
    func restart()
}

struct QuizAppView<ViewModel: QuizViewModel>: View {
    @State var viewModel: ViewModel
    
    var body: some View {
        if viewModel.showScore {
            QuizCompletionView(score: viewModel.score) {
                viewModel.restart()
            }
        } else {
            VStack {
                prompt(question: viewModel.currentQuestion)
                
                questionBody(
                    question: viewModel.currentQuestion,
                    questionNumber: "\(viewModel.currentQuestionIndex + 1) / \(viewModel.questionsCount)"
                )
                
                Spacer()
                
                submitButton()
            }
        }
    }
    
    @ViewBuilder
    func prompt(question: Question) -> some View {
        VStack(alignment: .leading, spacing: 8.0) {
            Text(question.prompt)
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Select an answer below")
                .font(.headline)
                .foregroundStyle(.gray)
        }
        .padding()
    }
    
    @ViewBuilder
    func questionBody(question: Question, questionNumber: String) -> some View {
        VStack(alignment: .leading, spacing: 8.0) {
            Text("Question \(questionNumber)")
                .font(.subheadline)
                .padding(.horizontal)
            
            Divider()
            
            VStack(spacing: 12.0) {
                ForEach(question.choices.indices, id: \.self) { index in
                    Button {
                        viewModel.updateAnswer(answer: question.choices[index])
                    } label: {
                        Text(question.choices[index])
                            .font(.body)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(.black)
                            .padding()
                            .frame(width: 360.0, alignment: .leading)
                            .overlay {
                                RoundedRectangle(cornerRadius: 8.0)
                                    .stroke(
                                        selectionColor(for: question.choices[index]),
                                        lineWidth: question.choices[index] == viewModel.selectedAnswer ? 2.0 : 1.0
                                    )
                            }
                    }
                }
            }
        }
        .padding(.leading)
    }
    
    @ViewBuilder
    func submitButton() -> some View {
        Button {
            viewModel.onSubmit()
        } label: {
            Text("Submit")
                .font(.headline)
                .foregroundStyle(.white)
                .padding()
                .frame(width: 360.0)
                .background(.blue)
                .clipShape(.rect(cornerRadius: 8.0))
        }
        .disabled(viewModel.selectedAnswer == nil)
        .opacity(viewModel.selectedAnswer == nil ? 0.6 : 1.0)
    }
    
    private func selectionColor(for selectedAnswer: String) -> Color {
        guard let previousAnswer = viewModel.selectedAnswer else {
            return .gray
        }
        return previousAnswer == selectedAnswer ? .blue : .gray
    }
}

@Observable
class MockQuizViewModel: QuizViewModel {
    private let quiz = Quiz.quizMock
    
    var currentQuestionIndex: Int = 0
    var currentQuestion: Question
    var questionsCount: Int
    var showScore = false
    var score: Int = 67
    var selectedAnswer: String?
    
    init() {
        self.questionsCount = quiz.questions.count
        self.currentQuestion = quiz.questions[0]
    }
    
    func onSubmit() {
        if currentQuestionIndex < questionsCount - 1 {
            currentQuestionIndex += 1
            currentQuestion = quiz.questions[currentQuestionIndex]
        } else {
            showScore = true
        }
    }
    
    func updateAnswer(answer: String?) {}
    func restart() {}
}

#Preview {
    QuizAppView(
        viewModel: MockQuizViewModel()
    )
}
