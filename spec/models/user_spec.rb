require 'rails_helper'

RSpec.describe User, type: :model do
  subject { build(:user) }
  describe 'validations' do
    it{ is_expected.to validate_presence_of(:name)}
    it{ is_expected.to validate_presence_of(:email)}
    it{ is_expected.to validate_presence_of(:password_digest)}
    it{ is_expected.to validate_uniqueness_of(:email).case_insensitive}
    # tests for email format
    it{ is_expected.to allow_value("user@gmail.com").for(:email)}
    it{ is_expected.not_to allow_value("user@.com").for(:email)}
    it{ is_expected.not_to allow_value("user.com").for(:email)}
    it{ should have_secure_password }
  end
  describe "associations" do
    it{ should have_many(:projects).dependent(:destroy)}
  end
  describe 'password hashing' do
    it 'hashes the password upon creation' do
      user = create(:user, password: '11111111')

      # The password_digest should exist and should NOT be the plain text password
      expect(user.password_digest).not_to be_nil
      expect(user.password_digest).not_to eq('11111111')

      # The authenticate method should work correctly
      expect(user.authenticate('11111111')).to be(user)
      expect(user.authenticate('wrongpassword')).to be(false)
    end
  end
end

