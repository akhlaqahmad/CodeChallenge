//
//  JobTitlePickerView.swift
//  WorkExperience
//
//  Created by Akhlaq Ahmad on 21/07/2025.
//

import Foundation
import SwiftUI

struct JobTitlePickerView: View {
    
    
//    @Published var jobTitles: [JobTitle] = []
//    @Published var searchText: String = ""
    
    @ObservedObject var viewModel: JobTitlePickerViewModel
    
    @State private var isPresented: Bool = false
    var onSelect: ((JobTitle) -> Void)?
    
    var body: some View {
        NavigationView {
            VStack  {
                TextField("Search Job Title", text: $viewModel.searchText)
                    .padding()
                    //.textFieldStyle(TextFieldLike)
                
                if viewModel.filteredJobTitles.isEmpty {
                    Text("Job title not found")
                        .foregroundStyle(.secondary)
                        .padding()
                } else {
                    List(viewModel.filteredJobTitles) { jobTitle in
                        Button {
                            onSelect?(jobTitle)
                            isPresented.toggle()
                        } label: {
                            Text(jobTitle.title)
                        }

                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle(Text("Search Job Title"))
            .task {
                await viewModel.loadJobTitles()
            }
        }
    }
}
