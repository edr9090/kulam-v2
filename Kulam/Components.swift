import SwiftUI

/// Green "verified" seal — Kulam's core trust signal.
struct VerifiedBadge: View {
    var size: CGFloat = 14
    var body: some View {
        Image(systemName: "checkmark.seal.fill")
            .font(.system(size: size, weight: .bold))
            .foregroundStyle(.white, KTheme.green)
    }
}

/// Circular avatar with initials.
struct Avatar: View {
    var person: Person
    var size: CGFloat = 26
    var body: some View {
        Text(person.initials)
            .font(.system(size: size * 0.42, weight: .bold))
            .foregroundColor(.white)
            .frame(width: size, height: size)
            .background(Circle().fill(person.color))
    }
}

/// Overlapping roster bubbles, like "who's going" on event apps.
struct RosterStack: View {
    var people: [Person]
    var size: CGFloat = 24
    var body: some View {
        HStack(spacing: -size * 0.34) {
            ForEach(people) { p in
                Avatar(person: p, size: size)
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
            }
        }
    }
}

/// Small rounded label (sport tag, skill level, filter chip).
struct Pill: View {
    var text: String
    var fill: Color
    var textColor: Color
    var bordered: Bool = false
    var leadingDot: Color? = nil

    var body: some View {
        HStack(spacing: 6) {
            if let dot = leadingDot {
                Circle().fill(dot).frame(width: 8, height: 8)
            }
            Text(text)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(textColor)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule().fill(fill)
                .overlay(bordered ? Capsule().stroke(KTheme.line, lineWidth: 1) : nil)
        )
    }
}
