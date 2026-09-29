/**
 * File: EqualizerWaveBar.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public struct EqualizerWaveBar: View {
    public var isAnimating: Bool
    public var barCount: Int
    public var barWidth: CGFloat
    public var maxHeight: CGFloat
    public var barColor: Color

    public init(
        isAnimating: Bool = true,
        barCount: Int = 4,
        barWidth: CGFloat = 3,
        maxHeight: CGFloat = 16,
        barColor: Color = brandAccent
    ) {
        self.isAnimating = isAnimating
        self.barCount = barCount
        self.barWidth = barWidth
        self.maxHeight = maxHeight
        self.barColor = barColor
    }

    public var body: some View {
        TimelineView(.animation(minimumInterval: 0.2)) { timeline in
            HStack(alignment: .bottom, spacing: 2) {
                ForEach(0..<barCount, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 1)
                        .fill(barColor)
                        .frame(width: barWidth, height: height(for: index, at: timeline.date))
                }
            }
        }
    }

    private func height(for index: Int, at date: Date) -> CGFloat {
        guard isAnimating else { return maxHeight * 0.4 }
        let phase = date.timeIntervalSinceReferenceDate * 2.2 + Double(index) * 0.9
        let fraction = 0.25 + 0.75 * (0.5 + 0.5 * sin(phase))
        return maxHeight * CGFloat(fraction)
    }
}

#Preview {
    EqualizerWaveBar(isAnimating: true, barColor: spatialCyan)
        .moviesAppTheme(.dark)
        .padding()
}
