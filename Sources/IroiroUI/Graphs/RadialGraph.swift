//
//  File.swift
//  IroiroUI
//
//  Created by Yuki Kuwashima on 2025/08/03.
//
// https://jp.pinterest.com/pin/292734044804676666/

import SwiftUI

public struct RadialGraph: View {

    @Environment(\.colorScheme) var colorScheme

    let valueText: String
    let unit: String
    let progress: CGFloat
    let tintColor: Color
    let tagText: String
    let lineWidth: CGFloat
    let fontSize: CGFloat

    public init(
        valueText: String,
        unit: String,
        progress: CGFloat,
        tintColor: Color,
        tagText: String,
        lineWidth: CGFloat,
        fontSize: CGFloat
    ) {
        self.valueText = valueText
        self.unit = unit
        self.progress = progress
        self.tintColor = tintColor
        self.tagText = tagText
        self.lineWidth = lineWidth
        self.fontSize = fontSize
    }

    public var body: some View {
        VStack {
            ColoredBackgroundLabel(
                text: tagText,
                fontSize: fontSize,
                tintColor: tintColor,
                foregroundColor: .white,
                cornerRadius: 24
            )
            ZStack {
                Circle()
                    .stroke(
                        tintColor.opacity(0.3),
                        style: StrokeStyle(lineWidth: lineWidth)
                    )
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        tintColor,
                        style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut(duration: 0.6), value: progress)
                VStack {
                    Text(valueText)
                        .font(.system(size: fontSize, weight: .bold))
                        .foregroundColor(.primary)
                    Text(unit)
                        .font(.system(size: fontSize * 0.8, weight: .bold))
                        .foregroundColor(.primary)
                }
            }
            .padding(20/2)
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: 24)
                .fill(colorScheme == .light ? .white : "333333".color)
        }
    }
}

#Preview {
    List {
        RadialGraph(
            valueText: "10.0",
            unit: "km",
            progress: 0.7,
            tintColor: .purple,
            tagText: "Jogging",
            lineWidth: 16,
            fontSize: 16
        )
        .frame(height: 200)
        .listRowBackground(Color.clear)
        .listRowInsets(.init())
        .listRowSeparator(.hidden)
    }
}
