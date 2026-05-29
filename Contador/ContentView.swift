import SwiftUI

struct ContentView: View {
    @State private var contador = 0
    @State private var texto = ""
    @State private var vistados = false

    var body: some View {
        NavigationStack {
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
                        vistados = true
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
            .navigationTitle("Inicio")
            // ✅ Forma correcta con NavigationStack
            .navigationDestination(isPresented: $vistados) {
                SegundaVista(contador: $contador)
            }
        }
    }
}

struct SegundaVista: View {
    @Binding var contador: Int
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 25) {
            Text("¡Segunda vista!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Presionaste 5 veces el botón")

            Button("Reiniciar y regresar") {
                contador = 0
                dismiss()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .navigationTitle("Acción")
    }
}

#Preview {
    ContentView()
}
