require "test_helper"

class UserMailerTest < ActionMailer::TestCase
  test "email_confirmation" do
    mail = UserMailer.with(user: users(:one)).email_confirmation
    assert_equal "Email confirmation", mail.subject
    assert_equal [ "eleven@example.com" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Confirm your email", mail.body.encoded
  end
end
