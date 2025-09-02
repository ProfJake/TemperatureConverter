
import SwiftUI
import Combine
import Foundation

struct TempConverter: View {
	
	@State private var viewModel = TempConverterViewModel()
	
	var body: some View {
		VStack(alignment: .center) {
			TextField("Enter temperature in \(viewModel.currentState.mode == .Celsius ? "°F" : "°C")", text: $viewModel.currentState.inputTemp)
				.padding(4)
				.clipShape(RoundedRectangle(cornerRadius: 5))
				.background(Color.white)
				.overlay {
					   RoundedRectangle(cornerRadius: 5)
						.stroke(Color.gray, lineWidth: 1)
				   }
			Spacer()
				.frame(height: 20)
			
			HStack {
				
				Button("Convert") { viewModel.convert()}
					.padding(.horizontal, 5)
					.padding(.vertical, 8)
					.foregroundStyle(.white)
					.background(Color.blue)
					.clipShape(RoundedRectangle(cornerRadius: 15))
					.overlay {
						RoundedRectangle(cornerRadius: 15)
							.stroke(Color.blue, lineWidth: 1)

						
					}
				
				
				Button("Switch Scale") { viewModel.switchScale() }
					.padding(.horizontal, 5)
					.padding(.vertical, 8)
					.foregroundStyle(.white)
					.background(Color.blue)
					.clipShape(RoundedRectangle(cornerRadius: 15))
					.overlay {
						RoundedRectangle(cornerRadius: 15)
							.stroke(Color.blue, lineWidth: 1)
					}
			}
			HStack{
				Text("Output: ")
				Text("\(viewModel.currentState.outputTemp) ° \(viewModel.currentState.mode == .Celsius ? "C" : "F")")
			}
		}
	}
}

@Observable
class TempConverterViewModel {
	struct State {
		var inputTemp = ""
		var mode: Temperature = .Celsius
		var outputTemp = ""
	}
	
	var currentState = State()
	
	func convert() {
		guard let inputNum = Double(currentState.inputTemp) else { return }
		currentState.outputTemp = "\(currentState.mode.convert(for: inputNum))"
	}
	
	func switchScale(){
		currentState.inputTemp = ""
		currentState.mode.switchScale()
	}
}
