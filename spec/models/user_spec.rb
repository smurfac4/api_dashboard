require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }
    it { is_expected.to validate_presence_of(:first_name) }
    it { is_expected.to validate_presence_of(:last_name) }
  end

  describe 'associations' do
    it { is_expected.to have_many(:api_keys).dependent(:destroy) }
    it { is_expected.to have_many(:dashboards).dependent(:destroy) }
    it { is_expected.to have_many(:audit_logs).dependent(:destroy) }
  end

  describe '#full_name' do
    let(:user) { create(:user, first_name: 'John', last_name: 'Doe') }

    it 'returns the full name' do
      expect(user.full_name).to eq('John Doe')
    end
  end

  describe '#generate_jwt' do
    let(:user) { create(:user) }

    it 'generates a JWT token' do
      token = user.generate_jwt
      expect(token).not_to be_nil
    end

    it 'can decode the generated token' do
      token = user.generate_jwt
      payload = User.decode_jwt(token)
      expect(payload[0]['user_id']).to eq(user.id)
    end
  end
end
