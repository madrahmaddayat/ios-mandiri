//
//  DisplayFormatter.swift
//  ios-mandiri
//
//  Created by IBK Indonesia on 29/12/26.
//

import Foundation

enum DisplayFormatter {
    private static let emptyText = "-"

    private static let apiDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    private static let displayDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "id_ID")
        formatter.dateFormat = "d MMMM yyyy"
        return formatter
    }()

    static func text(_ text: String?) -> String {
        guard let text, !text.isEmpty else { return emptyText }
        return text
    }

    static func runtime(_ minutes: Int?) -> String {
        guard let minutes, minutes > 0 else { return emptyText }
        return "\(minutes) menit"
    }

    static func rating(_ rating: Double?) -> String {
        guard let rating, rating > 0 else { return emptyText }
        return String(format: "%.1f", rating)
    }

    static func date(_ text: String?) -> String {
        guard let text, let date = apiDateFormatter.date(from: text) else { return emptyText }
        return displayDateFormatter.string(from: date)
    }
}
