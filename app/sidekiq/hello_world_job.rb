class HelloWorldJob
  include Sidekiq::Job

  def perform()
    # Do something
    puts "Hello, World!"
  end
end
