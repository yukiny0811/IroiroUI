//
//  File.swift
//  IroiroUI
//
//  Created by Yuki Kuwashima on 2025/08/03.
//
// https://jp.pinterest.com/pin/633459503865170648/

import SwiftUI

public struct Card2: View {

    @Environment(\.colorScheme) var colorScheme

    let imageSystemName: String
    let title: String
    let subTitle: String
    let trailingText: String

    public init(
        imageSystemName: String,
        title: String,
        subTitle: String,
        trailingText: String
    ) {
        self.imageSystemName = imageSystemName
        self.title = title
        self.subTitle = subTitle
        self.trailingText = trailingText
    }

    public var body: some View {
        HStack {
            Image(systemName: imageSystemName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 30)
            VStack(alignment: .leading) {
                Text(title)
                    .font(.system(size: 18))
                    .bold()
                Text(subTitle)
                    .font(.system(size: 12))
                    .bold()
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(trailingText)
                .font(.system(size: 18))
                .bold()
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(colorScheme == .light ? Color.white : "333333".color)
        )
    }
}

#Preview {
    Card2(
        imageSystemName: "carrot.fill",
        title: "Carrot",
        subTitle: "Very Tasty",
        trailingText: "123"
    )
    Card2(
        imageSystemName: "carrot.fill",
        title: "Carrot",
        subTitle: "Very Tasty",
        trailingText: "123"
    )
}
