require 'rails_helper'
RSpec.describe "Project workflow", type: :feature do
  scenario "user creates a new project and adds a task" do
    # Step 1 signup
    visit new_user_path
    fill_in "Name", with: "Test User"
    fill_in "Email", with: "test@example.com"
    fill_in "Password", with: "password123"
    click_button "Sign up"

    expect(page).to have_content("You have signed up successfully!")

    #step 2 create a new project
    click_link "New Project"
    fill_in "Title", with: "Test Project"
    fill_in "Description", with: "Test Description. This is a description of my awesome project."
    click_button "Create Project"

    expect(page).to have_content("Project was successfully created.")
    expect(page).to have_content("Test Project")

    # step 3 and 4 add a task and see it in page
    fill_in "Title", with: "Finish the spec"
    click_button "Add task"
    expect(page).to have_content("Task was successfully created.")
    expect(page).to have_content("Finish the spec")
  end
end