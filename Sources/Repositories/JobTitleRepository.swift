import Foundation
import Combine

protocol JobTitleRepository {
    func getJobTitles() async throws -> [JobTitle]
}

class JobTitleRepositoryImpl: JobTitleRepository {
    private let jobTitleService: JobTitleService

    private var jobTitles: [JobTitle]?

    init(jobTitleService: JobTitleService) {
        self.jobTitleService = jobTitleService
    }

    func getJobTitles() async throws -> [JobTitle] {
        if let jobTitles {
            return jobTitles
        }

        let fetchedJobTitle = try await jobTitleService.getJobTitles()
        jobTitles = fetchedJobTitle
        return fetchedJobTitle
    }
}

// USAGE:
//private let jobTitleRepository = JobTitleRepositoryImpl(jobTitleService: JobTitleService())
//
//let jobTitlesData = try await jobTitleRepository.getJobTitles()

