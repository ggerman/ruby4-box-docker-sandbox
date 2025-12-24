b1 = Ruby::Box.new
b1.eval <<~R
  $LOAD_PATH.unshift "/app/lib/v1"
  require "logger"

  class Foo
    def hello
      l = Logger.new
      l.format("Hello Ruby")
    end
  end
R

b2 = Ruby::Box.new
b2.eval <<~R
  $LOAD_PATH.unshift "/app/lib/v2"
  require "logger"

  class Foo
    def hello
      l = Logger.new
      l.format("Hello Ruby")
    end
  end
R

puts b1::Foo.new.hello
puts b2::Foo.new.hello
