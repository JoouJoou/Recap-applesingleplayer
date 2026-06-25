import SwiftUI

struct SettingToggleRow: View {

    let title: String

    @Binding var isOn: Bool

    var body: some View {

        HStack {

            Text(title)
                .foregroundColor(.white)

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(.purple)
        }
        .padding(.vertical, 10)
    }
}

#Preview {
    SettingToggleRow(title: "Concluida", isOn: Binding.constant(false))
}
