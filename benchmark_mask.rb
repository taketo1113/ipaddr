require "./lib/ipaddr"
require "benchmark"

# for ruby 3.1
puts "IPAddr#maks!(): " + RUBY_DESCRIPTION
time = Benchmark.realtime do
  IPAddr.new("192.0.2.1/" + "1" * 16_000 + "x") rescue nil
  IPAddr.new("2001:db8::1/" + "1" * 16_000 + "x") rescue nil
end
puts "#{time} sec"

# for ruby 3.2+
n = 1_000

Benchmark.bmbm do |x|
  x.report("IPAddr#maks!: " + RUBY_DESCRIPTION) do
    n.times { IPAddr.new("192.0.2.1/" + "1" * 16_000 + "x") rescue nil }
    n.times { IPAddr.new("2001:db8::1/" + "1" * 16_000 + "x") rescue nil }
  end
end
