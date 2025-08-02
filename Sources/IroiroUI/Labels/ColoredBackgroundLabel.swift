//
//  File.swift
//  IroiroUI
//
//  Created by Yuki Kuwashima on 2025/08/03.
//

import SwiftUI

public struct ColoredBackgroundLabel: View {

    let text: String
    let fontSize: CGFloat
    let tintColor: Color
    let foregroundColor: Color
    let cornerRadius: CGFloat

    public init(
        text: String,
        fontSize: CGFloat,
        tintColor: Color,
        foregroundColor: Color,
        cornerRadius: CGFloat
    ) {
        self.text = text
        self.fontSize = fontSize
        self.tintColor = tintColor
        self.foregroundColor = foregroundColor
        self.cornerRadius = cornerRadius
    }

    public var body: some View {
        Text(text)
            .font(.system(size: fontSize))
            .foregroundStyle(foregroundColor)
            .foregroundStyle(tintColor)
            .bold()
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(tintColor)
            }
    }
}

#Preview {
    ColoredBackgroundLabel(
        text: "Today at 11:12",
        fontSize: 18,
        tintColor: .orange,
        foregroundColor: .white,
        cornerRadius: 24
    )
}
