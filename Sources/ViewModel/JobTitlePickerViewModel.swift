//
//  JobTitlePickerViewModel.swift
//  WorkExperience
//
//  Created by Akhlaq Ahmad on 21/07/2025.
//

import Foundation
import Combine

class JobTitlePickerViewModel: ObservableObject {
    @Published var jobTitles: [JobTitle] = []
    @Published var searchText: String = ""
    
    private let jobTitleRepo: JobTitleRepository
    
    init(jobTitleRepo: JobTitleRepository) {
        self.jobTitleRepo = jobTitleRepo
    }
    
    
    func loadJobTitles() async {
        do {
            let titles = try await jobTitleRepo.getJobTitles()
            self.jobTitles = titles
        } catch {
            self.jobTitles = []
            print("Handle error: \(error)")
        }
    }
    
    var filteredJobTitles: [JobTitle] {
        if searchText.isEmpty {
            return jobTitles
        } else {
            return jobTitles.filter {
                $0.title.localizedStandardContains(searchText)
            }
        }
            
    }
    

    
}
