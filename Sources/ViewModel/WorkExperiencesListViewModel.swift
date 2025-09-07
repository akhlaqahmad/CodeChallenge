import SwiftUI

class WorkExperiencesListViewModel: ObservableObject {
    @Published var experiences: [WorkExperienceViewData] = []

    @Published var currentExperienceIndex: Int?

    private var hiddenFormVm: WorkExperienceFormViewModel?

    var formVm: WorkExperienceFormViewModel {
        if let hiddenFormVm {
            return hiddenFormVm
        } else {
            let newFormVM: WorkExperienceFormViewModel

            if let currentExperienceIndex, currentExperienceIndex >= 0 && currentExperienceIndex < experiences.count {
                newFormVM = WorkExperienceFormViewModel(experiences[currentExperienceIndex])
            }
            else {
                newFormVM = WorkExperienceFormViewModel(nil)
            }

            hiddenFormVm = newFormVM
            return newFormVM
        }
    }

    func resetForm() {
        currentExperienceIndex = nil
        hiddenFormVm = nil
    }

    func upsertExperience(_ experience: WorkExperienceViewData) {
        var newExperiences = experiences
        if let currentExperienceIndex, currentExperienceIndex >= 0 && currentExperienceIndex < experiences.count {
            newExperiences[currentExperienceIndex] = experience
        } else {
            newExperiences.append(experience)
        }
        experiences = newExperiences
    }

    func deleteCurrentExperience() {
        if let currentExperienceIndex, currentExperienceIndex >= 0 && currentExperienceIndex < experiences.count {
            experiences.remove(at: currentExperienceIndex)
        }
    }
}

extension WorkExperiencesListViewModel: Hashable {
    static func == (lhs: WorkExperiencesListViewModel, rhs: WorkExperiencesListViewModel) -> Bool {
        return lhs.hashValue == rhs.hashValue
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(self))
    }
}
