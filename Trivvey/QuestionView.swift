//
//  QuestionView.swift
//  Trivvey
//
//  Created by Sarayu Pesala on 4/10/26.
//

import SwiftUI

struct QuestionView: View {
    let question: Question
    @State private var selectedLetter: String? = nil
    
    var body: some View {
        VStack(spacing: 15) {
            Text(question.question)
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray4))
                .cornerRadius(12)
                .padding(.horizontal)
            
            Button {
                selectedLetter = "A"
            } label: {
                HStack {
                    Text("A. \(question.A)")
                        .foregroundStyle(.black)
                    Spacer()
                }
                .padding()
                .background(selectedLetter == "A" ? Color.blue.opacity(0.6) : Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding(.horizontal)
            
            Button {
                selectedLetter = "B"
            } label: {
                HStack {
                    Text("B. \(question.B)")
                        .foregroundStyle(.black)
                    Spacer()
                }
                .padding()
                .background(selectedLetter == "B" ? Color.blue.opacity(0.6) : Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding(.horizontal)
            
            Button {
                selectedLetter = "C"
            } label: {
                HStack {
                    Text("C. \(question.C)")
                        .foregroundStyle(.black)
                    Spacer()
                }
                .padding()
                .background(selectedLetter == "C" ? Color.blue.opacity(0.6) : Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding(.horizontal)
            
            Button {
                selectedLetter = "D"
            } label: {
                HStack {
                    Text("D. \(question.D)")
                        .foregroundStyle(.black)
                    Spacer()
                }
                .padding()
                .background(selectedLetter == "D" ? Color.blue.opacity(0.6) : Color(.systemGray6))
                .cornerRadius(12)
            }
            .padding(.horizontal)
            
            
            if let selected = selectedLetter {
                Text(selected == question.answer ? "Correct!" : "Incorrect!")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(selected == question.answer ? .green : .red)
            }
            Spacer()
        }
        .padding(.top)
    }
}
