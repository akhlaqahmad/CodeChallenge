import SwiftUI

struct WorkExperienceFormView: View {
    @Environment(\.dismiss) var dismiss

    @ObservedObject var vm: WorkExperienceFormViewModel
    @StateObject private var viewModel = JobTitlePickerViewModel(jobTitleRepo: JobTitleRepositoryImpl(jobTitleService: JobTitleService()))

    let addExperience: ((WorkExperienceViewData) -> Void)
    let deleteExperience: () -> Void
    
    @State private var showPicker: Bool = false
    @State private var selectedJobTitle: JobTitle?
    

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .center, spacing: LayoutSpacing.m) {
                formFields

                Button(vm.buttonTitle, action: {
                    if let experience = vm.experience {
                        addExperience(experience)
                        dismiss()
                    }
                })
                .buttonStyle(PrimaryButtonStyle(size: .large))

                if vm.showDeleteButton {
                    LabelButton(style: .destructive, title: "Delete", font: .body1.regular) {
                        deleteExperience()
                        dismiss()
                    }
                }
            }
            .padding([.leading, .trailing], LayoutSpacing.s)
        }
        .navigationTitle("Add work experience")
        .navigationBarTitleDisplayMode(.inline)
        .withCustomBackButton()
        .padding([.top], LayoutSpacing.l)
        .foregroundColor(.textDefault)
        .background(Color.surfaceDefault)
        .safeAreaInset(edge: .bottom, spacing: LayoutSpacing.appleMagicNumber) {
            EmptyView().frame(height: 0)
        }
    }

    private var formFields: some View {
        VStack(alignment: .leading, spacing: LayoutSpacing.m) {
            VStack(alignment: .leading, spacing: LayoutSpacing.xs) {
                Text("Job Title")
                    .font(.body1.regular)

                TextField("", text: $vm.jobTitle)
                    .disabled(true)
                    .textInputAutocapitalization(.never)
                    .font(.body1.regular)
                    .frame(minHeight: LayoutSpacing.l)
                    .withTextFieldBorder(borderColor: .linesBorder)
                    .onTapGesture {
                        showPicker = true
                    }
                    
            }

            VStack(alignment: .leading, spacing: LayoutSpacing.xs) {
                Text("Company")
                    .font(.body1.regular)
                
                TextField("", text: $vm.companyName)
                    .textInputAutocapitalization(.never)
                    .font(.body1.regular)
                    .frame(minHeight: LayoutSpacing.l)
                    .withTextFieldBorder(borderColor: .linesBorder)
            }
        }
        .font(.body1.regular)
        .sheet(isPresented: $showPicker) {
            JobTitlePickerView(viewModel: viewModel, onSelect: { jobTitle in
                    vm.jobTitle = jobTitle.title
                    showPicker = false
                })
                
        }
    }
}

#Preview {
    let experience = WorkExperienceViewData(
        jobTitle: "Job Title long long long",
        companyName: "Company name that really long"
    )

    let vm = WorkExperienceFormViewModel(experience)

    return WorkExperienceFormView(
        vm: vm,
        addExperience: { _ in },
        deleteExperience: { }
    )
}
