import SwiftUI

struct SectionTitle: View {

    let title: String

    var body: some View {

        Text(title)
            .font(.headline)
            .foregroundColor(.white.opacity(0.85))
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
