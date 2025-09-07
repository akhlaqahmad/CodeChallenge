import SwiftUI

class WorkExperienceFormViewModel: ObservableObject {
    @Published var isUpdateMode: Bool = false

    @Published var jobTitle: String = ""
    @Published var companyName: String = ""

    init(_ experience: WorkExperienceViewData?) {
        updateFormValue(experience)
    }

    private func updateFormValue(_ experience: WorkExperienceViewData?) {
        guard let experience else {
            isUpdateMode = false
            return
        }

        isUpdateMode = true

        jobTitle = experience.jobTitle
        companyName = experience.companyName
    }

    var buttonTitle: String {
        isUpdateMode ? "Update" : "Save"
    }

    var showDeleteButton: Bool { isUpdateMode }

    var experience: WorkExperienceViewData? {
        guard jobTitle.isNotEmpty && companyName.isNotEmpty
        else { return nil }

        return WorkExperienceViewData(jobTitle: jobTitle,
                                      companyName: companyName)
    }
}
