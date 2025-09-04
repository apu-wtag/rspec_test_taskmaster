require 'rails_helper'

RSpec.describe "Projects", type: :request do
  let(:user) {create :user}
  let(:other_user) {create :user}
  let(:project) {create(:project, user: user)}
  before do
    sign_in user
  end
  describe "GET /index" do
    it "returns http success" do
      get projects_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /show" do
    context "as an authorized user" do
      it 'returns a successful response' do
        get project_path(project)
        expect(response).to have_http_status(:success)
      end
    end
    context "as an authorized user" do
      it 'redirects to root path' do
        sign_in other_user
        get project_path(project)
        expect(response).to redirect_to(root_path)
      end
    end
  end

  # describe "GET /new" do
  #   it "returns http success" do
  #     get "/projects/new"
  #     expect(response).to have_http_status(:success)
  #   end
  # end

  describe "Post /create" do
    context "with valid attributes" do
      let(:valid_attributes) {
        {
          project: {
            title: "New Project",
            description: "New Description New Project New Project New Project New Project"
          }
        }
      }
      it 'creates a new project' do
        expect{
          post projects_path, params: valid_attributes
        }.to change{user.projects.reload.count}.by(1)
      end
      it 'redirects to the created project' do
        post projects_path, params: valid_attributes
        expect(response).to redirect_to(project_path(Project.last))
      end
    end
    context "with invalid attributes" do
      let(:invalid_attributes) {
        {
          project: {
            title: "",
            description: ""
          }
        }
      }
      it 'does not creates a new project' do
        expect{
          post projects_path, params: invalid_attributes
        }.not_to change(user.projects, :count)
      end
      it 're renders new with a status unprocessable entity' do
        post projects_path, params: invalid_attributes
        expect(response).to have_http_status(:unprocessable_entity)
        expect(response).to render_template(:new)
      end
    end
  end

  # describe "GET /edit" do
  #   it "returns http success" do
  #     get "/projects/edit"
  #     expect(response).to have_http_status(:success)
  #   end
  # end
  #
  # describe "GET /update" do
  #   it "returns http success" do
  #     get "/projects/update"
  #     expect(response).to have_http_status(:success)
  #   end
  # end
  #
  # describe "GET /destroy" do
  #   it "returns http success" do
  #     get "/projects/destroy"
  #     expect(response).to have_http_status(:success)
  #   end
  # end

end
