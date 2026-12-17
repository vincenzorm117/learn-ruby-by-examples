# 105: Nested data
#
# Arrays and hashes can hold each other, to any depth. This is how data from
# JSON files and web APIs looks. `dig` reaches deep into it, and gives nil as
# soon as a level is missing.
#
# Run: ./run 105

library = {
  name: "City Library",
  books: [
    { title: "Dune", tags: %w[scifi classic], loans: [{ who: "ada" }] },
    { title: "Emma", tags: %w[romance], loans: [] }
  ]
}

p library[:books][0][:title]           # "Dune"
p library.dig(:books, 0, :loans, 0, :who) # "ada"
p library.dig(:books, 1, :loans, 0, :who) # nil
p library.dig(:shelves, 0)                # nil

titles = library[:books].map { |book| book[:title] }
p titles

all_tags = library[:books].flat_map { |book| book[:tags] }
p all_tags

on_loan = library[:books].reject { |book| book[:loans].empty? }
p on_loan.map { |book| book[:title] }

# TRY IT: add a third book, and count how many books have the tag "classic".
