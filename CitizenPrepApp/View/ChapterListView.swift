//
//  ChapterListView.swift
//  CitizenPrepApp
//
//  Created by Vikram Kumar on 10/11/26.
//

import SwiftUI

import SwiftUI

struct ChapterListView: View {
    @StateObject private var viewModel = ChapterListViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    @State private var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 0) {
                HomeHeaderView(isStartEnabled: viewModel.firstChapter != nil) {
                    if let first = viewModel.firstChapter {
                        path.append(first)
                    }
                }

                switch viewModel.state {
                case .loading:
                    ProgressView()
                        .frame(maxHeight: .infinity)
                case .failed(let message):
                    Text(message)
                        .frame(maxHeight: .infinity)
                case .loaded(let chapters):
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(chapters) { chapter in
                                NavigationLink(value: chapter) {
                                    BookCardView(chapter: chapter)
                                        .frame(maxWidth: 340)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(16)
                    }
                }
            }
            .background(AppTheme.screenBackground.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Chapter.self) { chapter in
                TopicListView(chapter: chapter)
            }
            .onAppear { viewModel.load() }
        }
    }
}
