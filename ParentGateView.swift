import SwiftUI

// MARK: - Parent Gate View
struct ParentGateView: View {
    let onSuccess: () -> Void
    let onCancel: () -> Void
    
    @State private var targetNumbers: [Int] = []
    @State private var tappedNumbers: [Int] = []
    @State private var showError = false
    
    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            
            VStack(spacing: AppTheme.Spacing.xl) {
                // Title
                Text("Parent Access")
                    .font(AppTheme.Typography.title)
                    .foregroundColor(.white)
                
                Text("Tap the numbers in order:")
                    .font(AppTheme.Typography.body)
                    .foregroundColor(.white.opacity(0.8))
                
                // Target numbers to tap
                HStack(spacing: AppTheme.Spacing.lg) {
                    ForEach(targetNumbers, id: \.self) { number in
                        Text("\(number)")
                            .font(AppTheme.Typography.title)
                            .foregroundColor(tappedNumbers.contains(number) ? AppTheme.Colors.success : .white)
                            .frame(width: 50, height: 50)
                            .background(
                                Circle()
                                    .fill(tappedNumbers.contains(number) 
                                          ? AppTheme.Colors.success.opacity(0.3) 
                                          : Color.white.opacity(0.2))
                            )
                    }
                }
                .padding(.vertical, AppTheme.Spacing.lg)
                
                // Number grid
                let shuffledNumbers = (1...9).shuffled()
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: AppTheme.Spacing.md) {
                    ForEach(shuffledNumbers, id: \.self) { number in
                        Button(action: {
                            tapNumber(number)
                        }) {
                            Text("\(number)")
                                .font(AppTheme.Typography.title)
                                .foregroundColor(.white)
                                .frame(width: 80, height: 80)
                                .background(
                                    RoundedRectangle(cornerRadius: AppTheme.Radius.medium)
                                        .fill(Color.white.opacity(0.15))
                                )
                        }
                    }
                }
                .frame(maxWidth: 300)
                
                if showError {
                    Text("That's not quite right. Try again!")
                        .font(AppTheme.Typography.body)
                        .foregroundColor(AppTheme.Colors.age4to6)
                }
                
                // Cancel button
                Button(action: onCancel) {
                    Text("Cancel")
                        .font(AppTheme.Typography.body)
                        .foregroundColor(.white.opacity(0.7))
                }
                .padding(.top, AppTheme.Spacing.lg)
            }
            .padding(AppTheme.Spacing.xxl)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.Radius.card)
                    .fill(Color(hex: "1A1A2E"))
            )
        }
        .onAppear {
            generateTargetNumbers()
        }
    }
    
    private func generateTargetNumbers() {
        targetNumbers = (1...9).shuffled().prefix(3).sorted()
        tappedNumbers = []
        showError = false
    }
    
    private func tapNumber(_ number: Int) {
        let expectedIndex = tappedNumbers.count
        
        if expectedIndex < targetNumbers.count && targetNumbers[expectedIndex] == number {
            tappedNumbers.append(number)
            
            if tappedNumbers.count == targetNumbers.count {
                // Success!
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    onSuccess()
                }
            }
        } else {
            // Wrong number
            showError = true
            tappedNumbers = []
            
            // Generate new numbers after a delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                generateTargetNumbers()
            }
        }
    }
}

#Preview {
    ParentGateView(onSuccess: {}, onCancel: {})
}
