//
//  AcitivityIndicatorView.swift
//  Recruitas
//
//  Created by coditas on 23/10/25.
//

import SwiftUI

struct ActivityIndicatorView: View {
    let status: ActivityStatus
    let message: String
    
    @State private var isRotating = false
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: status.icon)
                .font(.system(size: 20))
                .foregroundColor(status.color)
                .rotationEffect(.degrees(isRotating && status == .loading ? 360 : 0))
                .animation(
                    status == .loading ?
                    Animation.linear(duration: 1).repeatForever(autoreverses: false) : .default,
                    value: isRotating
                )
            
            Text(message)
                .font(.subheadline)
                .foregroundColor(.primary)
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(status.color.opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(status.color.opacity(0.3), lineWidth: 1)
        )
        .onAppear {
            if status == .loading {
                isRotating = true
            }
        }
        .onChange(of: status) { _ , newStatus in
            isRotating = newStatus == .loading
        }
    }
}

#Preview {
    ActivityIndicatorView(status: ActivityStatus.error, message: "loading please wait")
}
