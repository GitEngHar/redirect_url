require "application_system_test_case"

class WhiteListsTest < ApplicationSystemTestCase
  setup do
    @white_list = white_lists(:one)
  end

  test "visiting the index" do
    visit white_lists_url
    assert_selector "h1", text: "White Lists"
  end

  test "creating a White list" do
    visit white_lists_url
    click_on "New White List"

    fill_in "Content", with: @white_list.content
    click_on "Create White list"

    assert_text "White list was successfully created"
    click_on "Back"
  end

  test "updating a White list" do
    visit white_lists_url
    click_on "Edit", match: :first

    fill_in "Content", with: @white_list.content
    click_on "Update White list"

    assert_text "White list was successfully updated"
    click_on "Back"
  end

  test "destroying a White list" do
    visit white_lists_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "White list was successfully destroyed"
  end
end
