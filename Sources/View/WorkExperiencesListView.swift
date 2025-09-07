import SwiftUI

enum WorkExperienceScreen: Hashable {
    case formView(vm: WorkExperiencesListViewModel)
}

struct WorkExperiencesListView: View {
    @EnvironmentObject private var navigator: Navigator

    @StateObject var vm: WorkExperiencesListViewModel = WorkExperiencesListViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: LayoutSpacing.s) {
                titleView

                ForEach(Array(vm.experiences.enumerated()), id: \.0) { index, exp in
                    WorkExperienceCardView(
                        jobTitle: exp.jobTitle,
                        companyName: exp.companyName,
                        showEditForm: { showWorkExperienceForm(index) }
                    )
                }
            }
            .padding(LayoutSpacing.m)
        }
        .navigationDestination(for: WorkExperienceScreen.self) { screen in
            if case .formView(let workExperiencesVm) = screen {
                WorkExperienceFormView(
                    vm: workExperiencesVm.formVm,
                    addExperience: { experience in
                        workExperiencesVm.upsertExperience(experience)
                        workExperiencesVm.resetForm()
                    },
                    deleteExperience: {
                        workExperiencesVm.deleteCurrentExperience()
                        workExperiencesVm.resetForm()
                    })
            }
        }
    }

    private var titleView: some View {
        HStack(spacing: LayoutSpacing.zero) {
            Text("Add your work experience")
                .font(.body1.bold)
                .foregroundColor(.textDefault)

            Spacer()

            if vm.experiences.count < 10 {
                Button(action: {
                    showWorkExperienceForm(nil)
                }, label: {
                    HStack(spacing: LayoutSpacing.xs) {
                        Image("iconAdd")
                            .resizable()
                            .frame(width: 18, height: 18)

                        Text("Add")
                    }
                    .frame(height: LayoutSpacing.appleMagicNumber)
                })
                .font(.paragraph1.regular)
                .foregroundColor(.textDefault)
            }
        }
    }

    func showWorkExperienceForm(_ index: Int?) {
        vm.resetForm()
        vm.currentExperienceIndex = index

        navigator.push(WorkExperienceScreen.formView(vm: vm))
    }
}

#Preview {
    return WorkExperiencesListView(vm: WorkExperiencesListViewModel())
}
