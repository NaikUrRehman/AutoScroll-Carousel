//
//  ContentView.swift
//  AutoScroll Carousel
//
//  Created by user on 06/01/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            AutoScrollingLeftwardsView()
            AutoScrollingRightwardsView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

struct AutoScrollingLeftwardsView: View {

    let features: [(icon: ImageResource, title: String)] = [
        (.cloudOff, "Offline Mode"),
        (.languageIcon, "100+ Languages"),
        (.noLimitsIcon, "No Usage Limits"),
        (.accuracyIcon, "AI-Powered Accuracy"),
        (.cloudOff, "Offline Mode"),
        (.languageIcon, "100+ Languages"),
        (.noLimitsIcon, "No Usage Limits"),
        (.accuracyIcon, "AI-Powered Accuracy")
    ]

    @State private var scrollOffset: CGFloat = 0
    @State private var timer: Timer?
    @State private var itemWidths: [Int: CGFloat] = [:]
    @State private var totalContentWidth: CGFloat = 0

    private let spacing: CGFloat = 12
    private let speed: CGFloat = 50

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: spacing) {

                // Duplicate content
                ForEach(0..<2, id: \.self) { _ in
                    ForEach(features.indices, id: \.self) { index in
                        FeatureListView(
                            icon: features[index].icon,
                            title: features[index].title
                        )
                        .fixedSize()
                        .background(
                            GeometryReader { geo in
                                Color.clear
                                    .onAppear {
                                        itemWidths[index] = geo.size.width
                                        calculateTotalWidth()
                                    }
                            }
                        )
                    }
                }
            }
            .offset(x: -scrollOffset)
        }
        .frame(height: 30)
        .clipped()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                startScrolling()
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    // MARK: - Width Calculation

    private func calculateTotalWidth() {
        guard itemWidths.count == features.count else { return }

        totalContentWidth = features.indices.reduce(0) { total, index in
            total + (itemWidths[index] ?? 0) + spacing
        }

        totalContentWidth -= spacing
    }

    // MARK: - Scrolling Logic

    private func startScrolling() {
        guard totalContentWidth > 0 else { return }

        timer?.invalidate()
        scrollOffset = 0

        timer = Timer.scheduledTimer(withTimeInterval: 1 / 60, repeats: true) { _ in
            scrollOffset += speed / 60

            if scrollOffset >= totalContentWidth {
                scrollOffset -= totalContentWidth
            }
        }
    }
}


struct AutoScrollingRightwardsView: View {

    let features: [(icon: ImageResource, title: String)] = [
        (.icCameraOutline, "Fast Camera Translations"),
        (.iconAd, "Ad-Free Experience"),
        (.icMicrophone3Outline, "Real-Time Voice Translation"),
        (.icCameraOutline, "Fast Camera Translations"),
        (.iconAd, "Ad-Free Experience"),
        (.icMicrophone3Outline, "Real-Time Voice Translation")
    ]

    @State private var scrollOffset: CGFloat = 0
    @State private var timer: Timer?
    @State private var itemWidths: [Int: CGFloat] = [:]
    @State private var totalContentWidth: CGFloat = 0

    private let spacing: CGFloat = 12
    private let speed: CGFloat = 50

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: spacing) {

                // Duplicate content for seamless scrolling
                ForEach(0..<2, id: \.self) { _ in
                    ForEach(features.indices, id: \.self) { index in
                        FeatureListView(
                            icon: features[index].icon,
                            title: features[index].title
                        )
                        .fixedSize()
                        .background(
                            GeometryReader { geo in
                                Color.clear
                                    .onAppear {
                                        itemWidths[index] = geo.size.width
                                        calculateTotalWidth()
                                    }
                            }
                        )
                    }
                }
            }
            .offset(x: scrollOffset)
        }
        .frame(height: 30)
        .clipped()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                startScrolling()
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    // MARK: - Width Calculation

    private func calculateTotalWidth() {
        guard itemWidths.count == features.count else { return }

        totalContentWidth = features.indices.reduce(0) { total, index in
            total + (itemWidths[index] ?? 0) + spacing
        }

        totalContentWidth -= spacing
    }

    // MARK: - Scrolling Logic

    private func startScrolling() {
        guard totalContentWidth > 0 else { return }

        timer?.invalidate()
        scrollOffset = -totalContentWidth

        timer = Timer.scheduledTimer(withTimeInterval: 1 / 60, repeats: true) { _ in
            scrollOffset += speed / 60

            if scrollOffset >= 0 {
                scrollOffset -= totalContentWidth
            }
        }
    }
}


struct FeatureListView: View {
    let icon: ImageResource
    let title: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .frame(width: 25, height: 25)
                .foregroundColor(.primary)
            
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.primary)
                .multilineTextAlignment(.leading)
        }
    }
}
