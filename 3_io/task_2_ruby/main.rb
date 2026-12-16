require 'date'
path = ARGV[0] || 'readings.tsv'
records = File.exist?(path) ? File.readlines(path, chomp: true).map { |l| l.split("\t", 3) } : []
puts 'Enter date YYYY-MM-DD, sensor ID, temperature C (or blank to finish):'
while (line = STDIN.gets)
  line = line.strip
  break if line.empty?
  date, sensor, value = line.split(/\s+/, 3)
  begin
    raise ArgumentError unless sensor && /\A[A-Za-z0-9_-]+\z/.match?(sensor) && value && /\A-?\d+(?:\.\d)?\z/.match?(value)
    date = Date.iso8601(date).iso8601
    tenths = (Rational(value) * 10).to_i
    raise ArgumentError unless (-500..1000).cover?(tenths)
    records << [date,sensor,tenths.to_s]
  rescue ArgumentError, TypeError
    puts 'Invalid reading'
  end
end
File.open(path,'w') { |f| records.each { |r| f.puts(r.join("\t")) } }
groups = Hash.new { |h,k| h[k] = [] }
records.each { |_,sensor,tenths| groups[sensor] << Integer(tenths) }
report = groups.sort.map do |sensor, values|
  format('%s: n=%d min=%.1f max=%.1f mean=%.2f C', sensor, values.size,
         values.min / 10.0, values.max / 10.0, values.sum / (10.0 * values.size))
end
puts report
File.write('report.txt',report.join("\n")+"\n")
