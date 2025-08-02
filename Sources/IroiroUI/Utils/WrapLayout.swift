//
//  File.swift
//  IroiroUI
//
//  Created by Yuki Kuwashima on 2025/08/03.
//

//https://github.com/FluidGroup/swiftui-WrapLayout?tab=readme-ov-file
//
//MIT License
//
//Copyright (c) 2022 Hiroshi Kimura
//
//Permission is hereby granted, free of charge, to any person obtaining a copy
//of this software and associated documentation files (the "Software"), to deal
//in the Software without restriction, including without limitation the rights
//to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//copies of the Software, and to permit persons to whom the Software is
//furnished to do so, subject to the following conditions:
//
//The above copyright notice and this permission notice shall be included in all
//copies or substantial portions of the Software.
//
//THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//SOFTWARE.

import SwiftUI

public struct WrapLayout: Layout {

    public struct CacheStorage {

        struct CalculatedElement {
            let element: Subviews.Element
            let size: CGSize
        }

        struct Line {

            var width: CGFloat = 0
            var height: CGFloat = 0

            var elements: [CalculatedElement] = []
        }

        var lines: [Line] = []

        func calculateSize(verticalSpacing: CGFloat) -> CGSize {

            // get a lenght from the longest line.
            let maxWidth = lines.max(by: { $0.width < $1.width })?.width ?? 0

            // get a total height by all lines.
            let totalHeight: CGFloat = lines.reduce(0) { partialResult, line in
                partialResult + line.height
            }

            // total spacing from each line.
            let verticalSpacing: CGFloat = (CGFloat(max(0, (lines.count - 1))) * verticalSpacing)

            return .init(width: maxWidth, height: totalHeight + verticalSpacing)

        }
    }

    public enum Alignment: String, Equatable, Hashable, Identifiable, CaseIterable {
        public var id: String { self.rawValue }
        case leading
        case center
        case trailing
    }

    private let horizontalSpacing: CGFloat
    private let verticalSpacing: CGFloat
    private let alignment: Alignment

    public init(
        alignment: Alignment = .leading,
        horizontalSpacing: CGFloat = 4,
        verticalSpacing: CGFloat = 4
    ) {
        self.alignment = alignment
        self.horizontalSpacing = horizontalSpacing
        self.verticalSpacing = verticalSpacing
    }

    public func makeCache(subviews: Subviews) -> CacheStorage {
        return .init()
    }

    public func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout CacheStorage
    ) -> CGSize {

        let bounds = CGRect(
            origin: .zero,
            size: .init(
                width: proposal.width ?? .infinity,
                height: proposal.height ?? .infinity
            )
        )

        // purge current cache
        cache.lines = []

        var offsetX: Double = 0
        var currentLine: CacheStorage.Line = .init()

        for (_, view) in subviews.enumerated() {

            let calculatedSize = view.sizeThatFits(
                .init(
                    width: bounds.width,
                    height: bounds.height
                )
            )

            if (offsetX + calculatedSize.width) >= bounds.width {
                // line break
                currentLine.width = offsetX

                offsetX = 0
                cache.lines.append(currentLine)
                currentLine = .init()
            }

            let calculatedElement = CacheStorage.CalculatedElement(
                element: view,
                size: calculatedSize
            )

            currentLine.elements.append(calculatedElement)

            // move cursor including spacing
            offsetX += calculatedSize.width + horizontalSpacing

            if currentLine.height < calculatedElement.size.height {
                currentLine.height = calculatedElement.size.height
            }

        }

        currentLine.width = offsetX
        cache.lines.append(currentLine)

        let size = cache.calculateSize(verticalSpacing: verticalSpacing)

        return size
    }

    public func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout CacheStorage) {
        switch alignment {
        case .leading:
            placeSubviewsLeading(in: bounds, proposal: proposal, subviews: subviews, cache: &cache)
        case .center:
            placeSubviewsCenter(in: bounds, proposal: proposal, subviews: subviews, cache: &cache)
        case .trailing:
            placeSubviewsTrailing(in: bounds, proposal: proposal, subviews: subviews, cache: &cache)
        }
    }

    private func placeSubviewsLeading(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout CacheStorage
    ) {

        var cursorY: CGFloat = 0
        var cursorX: CGFloat = 0

        for line in cache.lines {

            for element in line.elements {

                element.element.place(
                    at: .init(
                        x: bounds.minX + cursorX,
                        y: bounds.minY + cursorY
                    ),
                    anchor: .topLeading,
                    proposal: .init(width: element.size.width, height: element.size.height)
                )

                cursorX += element.size.width + horizontalSpacing

            }

            cursorX = 0
            cursorY += line.height + verticalSpacing

        }

    }

    private func placeSubviewsCenter(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout CacheStorage
    ) {
        var cursorY: CGFloat = 0

        for line in cache.lines {
            // 各行の幅を考慮して中央揃えの開始位置を計算
            let startX = (bounds.width - line.width) / 2
            var cursorX = startX

            for element in line.elements {
                element.element.place(
                    at: CGPoint(
                        x: bounds.minX + cursorX,
                        y: bounds.minY + cursorY
                    ),
                    anchor: .topLeading,
                    proposal: .init(width: element.size.width, height: element.size.height)
                )

                cursorX += element.size.width + horizontalSpacing
            }

            // 次の行へ移動
            cursorY += line.height + verticalSpacing
        }
    }

    private func placeSubviewsTrailing(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout CacheStorage
    ) {
        var cursorY: CGFloat = 0

        for line in cache.lines {
            // 各行の幅を考慮して右揃えの開始位置を計算
            let startX = bounds.width - line.width
            var cursorX = startX

            for element in line.elements {
                element.element.place(
                    at: CGPoint(
                        x: bounds.minX + cursorX,
                        y: bounds.minY + cursorY
                    ),
                    anchor: .topLeading,
                    proposal: .init(width: element.size.width, height: element.size.height)
                )

                cursorX += element.size.width + horizontalSpacing
            }

            // 次の行へ移動
            cursorY += line.height + verticalSpacing
        }
    }

}

#Preview {
    VStack {
        WrapLayout(alignment: .leading) {
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
        }
        Spacer().frame(height: 50)
        WrapLayout(alignment: .center) {
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
        }
        Spacer().frame(height: 50)
        WrapLayout(alignment: .trailing) {
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
            Text("あああ")
        }
    }
}

