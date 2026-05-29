import SwiftUI

struct ContentView: View {
    
    @State private var contador = 0
    @State private var texto = ""
    @State private var mensajealerta = false
    
    var body: some View {
        VStack(spacing: 25) {
            
            Text("Contador de Botón")
                .font(.title)
                .fontWeight(.bold)
            
            TextField("Escribe aqui.", text: $texto)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Text("Has presionado el botón: \(contador) veces")
                .font(.headline)
            
            Button(action: {
                contador += 1
                
                if contador == 5 {
                    mensajealerta = true
                }
                
            }) {
                Text("Presionar")
                    .padding()
                    .background(contador >= 5 ? Color.gray : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(contador >= 5)
        }
        .padding()
        
        .alert("Alcanzaste limite!!!", isPresented: $mensajealerta) {
            Button("Reiniciar") {
                contador = 0
            }
            
            Button("Cancelar", role: .cancel) {
                
            }
        } message: {
            Text("5 clicks permitidos")
        }
    }
}

#Preview {
    ContentView()
}
