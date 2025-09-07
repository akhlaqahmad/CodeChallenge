import SwiftUI

struct WorkExperienceViewData: Hashable {
    let jobTitle: String
    let companyName: String

    func toWorkExperience() -> WorkExperience {
        WorkExperience(jobTitle: jobTitle,
                       businessName: companyName)
    }

    static func from(
        _ workExperience: WorkExperience
    ) -> WorkExperienceViewData? {
        return WorkExperienceViewData(jobTitle: workExperience.jobTitle,
                                      companyName: workExperience.businessName)
    }
}
