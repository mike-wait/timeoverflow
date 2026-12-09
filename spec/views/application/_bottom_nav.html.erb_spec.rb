RSpec.describe 'application/_bottom_nav' do
  let(:member) { Fabricate(:member) }
  let(:user) { member.user }

  before do
    allow(view).to receive(:current_user).and_return(user)
    allow(view).to receive(:current_organization).and_return(member.organization)
  end

  it 'links to the main sections, the new post forms and the account' do
    render partial: 'application/bottom_nav'

    expect(rendered).to include(offers_path, inquiries_path, new_offer_path, new_inquiry_path,
                                users_path, user_path(user))
    expect(rendered).to include(I18n.t('application.bottom_nav.my_account'))
  end

  it 'shows the balance of the member account' do
    member.account.update_column(:balance, 5400)

    render partial: 'application/bottom_nav'

    expect(rendered).to include('1:30')
  end
end
