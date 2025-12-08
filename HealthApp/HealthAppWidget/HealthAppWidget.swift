//
//  HealthAppWidget.swift
//  HealthAppWidget
//
//  Created by Rudi Butarbutar on 08/12/25.
//

import WidgetKit
import SwiftUI

struct SimpleEntry: TimelineEntry {
    let date: Date
    let value: Int64
}

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), value: 0)
    }

    func getSnapshot(in context: Context,
                     completion: @escaping (SimpleEntry) -> ()) {
        completion(loadEntry())
    }

    func getTimeline(in context: Context,
                     completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        let entry = loadEntry()
        
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }
    
    private func loadEntry() -> SimpleEntry {
        guard let defaults = UserDefaults(suiteName: "group.hrv.app") else {
            print("Widget: FAILED to get UserDefaults for App Group — using placeholder value 0")
            return SimpleEntry(date: Date(), value: 0)
        }

        var value = defaults.integer(forKey: "latestHRV")
        if value < 0 { value = 0 }
        if value > 100 { value = 100 }
        print("Widget: loaded latestHRV =", value)

        return SimpleEntry(date: Date(), value: Int64(value))
    }
}

struct HRVComplicationView: View {
    let entry: SimpleEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        Group {
            switch family {
            case .accessoryCircular:
                circularGauge
            case .accessoryCorner:
//                cornerGauge
                circularGauge
            case .accessoryInline:
                Text("HRV: \(entry.value)ms")
            default:
                circularGauge
//                Text("HRV: \(entry.value)")
            }
        }
        .containerBackground(for: .widget) {
            Color.clear
        }
    }

    private var circularGauge: some View {
        let clamped = min(max(Double(entry.value), 0), 150)

        return Gauge(value: clamped, in: 0...150) {
            Text("HRV")
        } currentValueLabel: {
            if entry.value >= 0 {
                Text("\(entry.value)")
                    .font(.system(size: 22, weight: .semibold, design: .rounded))
            } else {
                Text("--")
                    .font(.system(size: 22, weight: .semibold, design: .rounded))
            }
        }
        .gaugeStyle(.accessoryCircular)
        .tint(
            Gradient(
                colors: [
                    Color(red: 1.00, green: 0.75, blue: 0.65),   // peach
                    Color(red: 1.00, green: 0.90, blue: 0.50),   // yellow
                    Color(red: 0.70, green: 0.90, blue: 0.60)    // green
                ]
            )
        )
    }
}


struct HRVComplication: Widget {
    let kind: String = "HRVComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            HRVComplicationView(entry: entry)
        }
        .configurationDisplayName("HRV")
        .description("Shows your latest HRV.")
        .supportedFamilies([.accessoryCircular, .accessoryCorner])
    }
}

#Preview("View – Circular", as: .accessoryCircular) {
    HRVComplication()
} timeline: {
    SimpleEntry(date: .now, value: 55)
}

#Preview("View – Corner", as: .accessoryCorner) {
    HRVComplication()
} timeline: {
    SimpleEntry(date: .now, value: 130)
}
