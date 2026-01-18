//
//  ContentView.swift
//  Kids Piggy Bank
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = PiggyBankViewModel()
    
    var body: some View {
        NavigationStack {
            ParentDashboardView(viewModel: viewModel)
                .navigationDestination(for: Kid.self) { kid in
                    ChildDetailView(viewModel: viewModel, kid: kid)
                }
                .navigationDestination(for: String.self) { value in
                    // Handle summary navigation
                    if value.starts(with: "summary-") {
                        let kidIdString = String(value.dropFirst("summary-".count))
                        if let kidId = UUID(uuidString: kidIdString),
                           let kid = viewModel.getKid(by: kidId) {
                            SummaryView(viewModel: viewModel, kid: kid)
                        }
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
