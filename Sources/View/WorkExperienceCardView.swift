import SwiftUI

struct WorkExperienceCardView: View {
    var jobTitle: String
    var companyName: String
    let showEditForm: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: LayoutSpacing.s) {
            HStack(spacing: .zero) {
                Text(jobTitle)
                    .font(.body1.regular)
                    .foregroundColor(.textDefault)

                Spacer()

                Button(action: {
                    showEditForm()
                }, label: {
                    HStack(spacing: LayoutSpacing.xs) {
                        Image("iconEdit")
                            .resizable()
                            .frame(width: 18, height: 18)

                        Text("Edit")
                    }
                })
                .font(.paragraph1.regular)
                .foregroundColor(.textDefault)
            }

            Text(companyName)
                .font(.body2.regular)
                .foregroundColor(.textGray)
        }
        .inCardContainer()
    }
}

#Preview {
    return WorkExperienceCardView(
        jobTitle: "Job Title long long long",
        companyName: "Company name that really long",
        showEditForm: {}
    )
    .padding(16)
}
