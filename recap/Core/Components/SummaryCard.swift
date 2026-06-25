//
//  SummaryCard.swift
//  recap
//
//  Created by Rogério Alves da Silva Júnior on 25/05/26.
//

import SwiftUI

struct SummaryCard: View {
    
    let summary: Summary
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            
            ZStack {
                
                if let imageData = summary.imageData,
                   let uiImage = UIImage(data: imageData) {
                    
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                    
                } else {
                    
                    Rectangle()
                        .fill(Color.white.opacity(0.08))
                        .overlay {
                            Image(systemName: summary.type.icon)
                                .font(.system(size: 34))
                                .foregroundColor(.white.opacity(0.6))
                        }
                }
            }
            .frame(width: (UIScreen.main.bounds.width - 56) / 2, height: 130)
            .clipped()
            
            Text(summary.title)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
                .padding(.horizontal, 10)
                .padding(.bottom, 10)
        }
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    
    ZStack {
        
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        SummaryCard(
            summary: Summary(
                startChapter: 7,
                endChapter: 10,
                title: "Resumo teste",
                content: "Resumo teste",
                type: .text
            )
        )
        .padding()
    }
}
