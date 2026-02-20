//
//  QuizCompletionView.swift
//  ContactsApp
//
//  Created by Arseniy on 2/20/26.
//

import SwiftUI

struct QuizCompletionView: View {
    var score: Int
    var restart: () -> Void
    
    init(score: Int, restart: @escaping () -> Void) {
        self.score = score
        self.restart = restart
    }

    var body: some View {
        VStack {
            Spacer()
            
            Text("Congratulations, you have completed the quiz!")
                .font(.title3)
                .multilineTextAlignment(.center)
            
            Text("You score is: \(score)%")
                .font(.title2)
                .multilineTextAlignment(.center)
            
            Spacer()
            
            restartButton()
        }
    }
    
    @ViewBuilder
    func restartButton() -> some View {
        Button {
            restart()
        } label: {
            Text("Start Over")
                .font(.headline)
                .foregroundStyle(.white)
                .padding()
                .frame(width: 360.0)
                .background(.blue)
                .clipShape(.rect(cornerRadius: 8.0))
        }
    }
}

#Preview {
    QuizCompletionView(
        score: 67,
        restart: {}
    )
}
