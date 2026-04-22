//
//  ContentView.swift
//  Trivvey
//
//  Created by Sarayu Pesala on 4/8/26.
//

import SwiftUI

struct ContentView: View {
    // store questions
    @State private var questions: [Question] = []
    
    var body: some View {
        NavigationStack {
            List(questions) { question in
                // Add NavigationLink to QuestionView for each question
                NavigationLink(question.question, destination: QuestionView(question: question))
            }
            // Add navigationTitle
            // Add shuffle button in toolbar
            .navigationTitle("Trivvey")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "shuffle") {
                        questions.shuffle()
                    }
                }
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            // decode the questions
            questions = try! JSONDecoder().decode([Question].self, from: data)
        }
    }
}

#Preview {
    ContentView()
}
