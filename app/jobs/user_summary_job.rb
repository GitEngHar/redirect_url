class UserSummaryJob
  include Sidekiq::Job

  def perform(*args)
    # Do something later
    @user_num = User.count.to_s + " users in total."
    puts(@user_num)
  end
end
