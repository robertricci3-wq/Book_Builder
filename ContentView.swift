import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationStack {
            if appState.selectedAgeBand == nil {
                AgeSelectionView()
            } else if appState.showParentDashboard {
                ParentDashboardView()
            } else {
                MainPlayView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
