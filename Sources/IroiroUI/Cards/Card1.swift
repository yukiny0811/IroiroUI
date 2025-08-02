//
//  File.swift
//  IroiroUI
//
//  Created by Yuki Kuwashima on 2025/08/03.
//
// https://jp.pinterest.com/pin/633459503865170648/

import SwiftUI

public struct Card1: View {

    @Environment(\.colorScheme) var colorScheme

    let imageSystemName: String
    let cornerRadius: CGFloat

    let title: String
    let numberString: String
    let unitString: String
    let labelString: String
    let labelColor: Color

    public init(
        imageSystemName: String,
        cornerRadius: CGFloat,
        title: String,
        numberString: String,
        unitString: String,
        labelString: String,
        labelColor: Color
    ) {
        self.imageSystemName = imageSystemName
        self.cornerRadius = cornerRadius
        self.title = title
        self.numberString = numberString
        self.unitString = unitString
        self.labelString = labelString
        self.labelColor = labelColor
    }

    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(colorScheme == .light ? .white : "333333".color)
            HStack {
                VStack(alignment: .leading) {
                    Image(systemName: imageSystemName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 30)
                    Text(title)
                        .font(.system(size: 18))
                        .bold()
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 0) {
                    HStack(alignment: .bottom) {
                        Text(numberString)
                            .font(.system(size: 30))
                            .bold()
                        Text(unitString)
                            .font(.system(size: 12))
                            .offset(y: -6)
                            .foregroundStyle(.secondary)
                    }
                    TintedBackgroundLabel(
                        text: labelString,
                        fontSize: 12,
                        tintColor: labelColor,
                        cornerRadius: 18
                    )
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
        }
        .listRowBackground(Color.clear)
        .listRowInsets(.init())
        .listRowSeparator(.hidden)
    }
}

#Preview {
    List {
        Card1(
            imageSystemName: "shoe",
            cornerRadius: 24,
            title: "Walking",
            numberString: "1234",
            unitString: "Steps",
            labelString: "Today at 12:34",
            labelColor: .orange
        )

        Card1(
            imageSystemName: "figure.strengthtraining.functional",
            cornerRadius: 24,
            title: "Running",
            numberString: "12.45",
            unitString: "km",
            labelString: "Today at 12:55",
            labelColor: .cyan
        )
    }
    .listRowSpacing(6)
}
