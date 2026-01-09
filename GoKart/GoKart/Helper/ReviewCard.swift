//
//  ReviewCard.swift
//  GoKart
//
//  Created by Naresh Kumar    on 06/01/26.
//

import SwiftUI

struct ReviewCard: View {
    let review: Review

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(review.reviewerName)
                    .fontWeight(.medium)
                Spacer()
                Text("⭐ \(review.rating)")
                    .font(.caption)
            }

            Text(review.comment)
                .font(.body)
                .foregroundColor(.secondary)

            Text(review.date)
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemBackground))
        )
    }
}
