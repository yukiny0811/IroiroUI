//
//  ContentView.swift
//  Demo
//
//  Created by Yuki Kuwashima on 2025/02/14.
//

import SwiftUI
import IroiroUI

struct ContentView: View {

    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        NavigationStack {
            ScrollView(.vertical) {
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
                    title: "Jogging",
                    numberString: "12.45",
                    unitString: "km",
                    labelString: "Today at 12:55",
                    labelColor: .cyan
                )
                HStack {
                    RadialGraph(
                        valueText: "1234",
                        unit: "Steps",
                        progress: 0.6,
                        tintColor: .purple,
                        tagText: "walking",
                        lineWidth: 12,
                        fontSize: 12
                    )
                    RadialGraph(
                        valueText: "10.0",
                        unit: "km",
                        progress: 0.7,
                        tintColor: .orange,
                        tagText: "Jogging",
                        lineWidth: 12,
                        fontSize: 12
                    )
                    RadialGraph(
                        valueText: "6.0",
                        unit: "hours",
                        progress: 0.3,
                        tintColor: .cyan,
                        tagText: "Sport",
                        lineWidth: 12,
                        fontSize: 12
                    )
                }
                Card2(
                    imageSystemName: "carrot.fill",
                    title: "にんじん",
                    subTitle: "おいしい",
                    trailingText: "123個"
                )
                Card2(
                    imageSystemName: "birthday.cake",
                    title: "ケーキ",
                    subTitle: "糖分だ",
                    trailingText: "2個"
                )
                Spacer()
            }
            .navigationTitle("運動ログ")
            .padding(.horizontal, 12)
            .background(colorScheme == .light ? "eeeeee".color : .black)
        }
    }
}

struct ContentView2: View {
    var body: some View {
        NavigationStack {
            List {
                Section("最近の運動") {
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
                        title: "Jogging",
                        numberString: "12.45",
                        unitString: "km",
                        labelString: "Today at 12:55",
                        labelColor: .cyan
                    )
                }
                Section("グラフ") {
                    ScrollView(.horizontal) {
                        HStack {
                            RadialGraph(
                                valueText: "1234",
                                unit: "Steps",
                                progress: 0.6,
                                tintColor: .purple,
                                tagText: "walking",
                                lineWidth: 16,
                                fontSize: 16
                            )
                            RadialGraph(
                                valueText: "10.0",
                                unit: "km",
                                progress: 0.7,
                                tintColor: .orange,
                                tagText: "Jogging",
                                lineWidth: 16,
                                fontSize: 16
                            )
                            RadialGraph(
                                valueText: "6.0",
                                unit: "hours",
                                progress: 0.3,
                                tintColor: .cyan,
                                tagText: "Sport",
                                lineWidth: 16,
                                fontSize: 16
                            )
                        }
                    }
                    .scrollIndicators(.never)
                    .listRowBackground(Color.clear)
                    .listRowInsets(.init())
                    .frame(height: 200)
                }
                Section("履歴") {
                    Card2(
                        imageSystemName: "carrot.fill",
                        title: "にんじん",
                        subTitle: "おいしい",
                        trailingText: "123個"
                    )
                    Card2(
                        imageSystemName: "birthday.cake",
                        title: "ケーキ",
                        subTitle: "糖分だ",
                        trailingText: "2個"
                    )
                }
            }
            .listRowSpacing(6)
            .navigationTitle("運動ログ")
        }
    }
}

#Preview {
    ContentView()
}
