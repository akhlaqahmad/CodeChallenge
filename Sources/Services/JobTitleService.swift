import Foundation

enum JobTitleServiceError: Error {
    case serverSideError
}

class JobTitleService {
    private func networkDelay() async {
        try? await Task.sleep(for: .seconds(Double.random(in: 0.5...3.0)))
    }

    func getJobTitles() async throws -> [JobTitle] {
        do {
            await networkDelay()

            let data: [JobTitleData] = try DataLoader.loadJson([JobTitleData].self, fileName: "job-titles")

            return toJobTitles(data)
        } catch {
            throw JobTitleServiceError.serverSideError
        }
    }

    private func toJobTitles(
        _ dto: [JobTitleData]
    ) -> [JobTitle] {
        return dto.map { JobTitle(title: $0.jobTitle, role: $0.role) }
    }
}

