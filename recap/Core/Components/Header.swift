import SwiftUI

struct Header: View {
    
    var body: some View {
        
        HStack {
            
            Text("Biblioteca")
                .foregroundStyle(.white)
                .bold()
                .font(.system(size: 30))
            
            Spacer()
            
            Image("memoji")
                .resizable()
                .frame(width: 50, height: 50)
        }
        .padding(.horizontal)
        .padding(.top, 10)
    }
}

#Preview {
    
    ZStack {
        LinearGradient.appBackground
            .ignoresSafeArea()
        
        VStack {
            Header()
            Spacer()
        }
    }
}
