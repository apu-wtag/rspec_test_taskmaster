module SignInHelper
  def sign_in(user, password: "11111111")
    post sign_in_path, params: { session: { email: user.email, password: password } }
    follow_redirect! if response.redirect?   # ensure session sticks
  end
end
