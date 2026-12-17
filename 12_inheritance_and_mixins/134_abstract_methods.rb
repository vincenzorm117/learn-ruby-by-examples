# 134: Methods subclasses must write
#
# Ruby has no abstract classes. A base class can call a method it does not
# provide, and raise NotImplementedError in a placeholder so a missing one
# gives a clear message. This "template method" style keeps the shared steps
# in the base class.
#
# Run: ./run 134

class Exporter
  def export(rows)
    [header, *rows.map { |row| format_row(row) }].join("\n")
  end

  def header = "# export"

  def format_row(_row)
    raise NotImplementedError, "#{self.class} must define format_row"
  end
end

class CsvExporter < Exporter
  def format_row(row) = row.join(",")
end

class TabExporter < Exporter
  def header = "# tab separated"
  def format_row(row) = row.join("\t")
end

class BrokenExporter < Exporter; end

rows = [[1, "a"], [2, "b"]]
puts CsvExporter.new.export(rows)
puts TabExporter.new.export(rows)

# BrokenExporter.new.export(rows) # ERROR NotImplementedError: BrokenExporter must define format_row

# TRY IT: add a JsonExporter, using require "json" and row.to_json.
