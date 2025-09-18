import Foundation
import SwiftUI

struct OwnNightEntryScreen: View {
    @StateObject private var loader: OwnNightWebLoader

    init(loader: OwnNightWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            OwnNightWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                OwnNightProgressIndicator(value: percent)
            case .failure(let err):
                OwnNightErrorIndicator(err: err)
            case .noConnection:
                OwnNightOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct OwnNightProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            OwnNightLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct OwnNightErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct OwnNightOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
