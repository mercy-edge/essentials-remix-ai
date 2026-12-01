#!/usr/bin/env ruby
# Rebuilds material species lists from the PBS evolution graph and appends
# invented materials for families Scarlet/Violet never named.
# Run from the repo root: ruby tools/build_pokemon_materials.rb

require "English"

ROOT = File.expand_path("..", __dir__)
load File.join(ROOT, "Plugins/Quest Journal/PokemonMaterialRules.rb")
load File.join(ROOT, "Plugins/Quest Journal/PokemonMaterials.rb")

UNCOUNTABLE = %w[
  sweat dirt gas slime sand ink cream paint goo down thread powder fluid
  toxin mucus sparks tears hair dust oil mud snow water wax gel honey wool
  silk nectar sap ash soot smoke mist dew venom acid energy fume salt juice
  fluff tarnish
].freeze

def plural_word(word)
  low = word.downcase
  return word if UNCOUNTABLE.include?(low) || low.end_with?("s")
  return word[0..-2] + "ves" if low.end_with?("fe")
  return word[0..-2] + "ves" if low.end_with?("f") && low[-2] != "f"
  return word + "es" if low.end_with?("ch", "sh", "x", "z")
  return word[0..-2] + "ies" if word.length > 1 && low.end_with?("y") && !"aeiou".include?(low[-2])
  word + "s"
end

def plural_name(name)
  parts = name.split(" ")
  parts[-1] = plural_word(parts[-1])
  parts.join(" ")
end

def item_id_for(name)
  stripped = name.unicode_normalize(:nfkd).gsub(/\p{Mn}/, "")
  stripped = stripped.gsub("♀", "F").gsub("♂", "M")
  stripped.upcase.gsub(/[^A-Z0-9]/, "")
end

def part_for(info)
  category = info[:category].to_s.downcase
  types = info[:types] || []
  shape = info[:shape].to_s
  if category == "fossil"
    return "Feather" if types.include?("FLYING")
    return "Shell" if types.include?("WATER") || types.include?("ROCK")
    return "Scales" if types.include?("DRAGON")
    return "Sparks" if types.include?("ELECTRIC")
    return "Dust"
  end
  rules = [
    [/mouse|rabbit|squirrel/, "Whisker"],
    [/\bbat\b/, "Fang"],
    [/superpower|wrestling|karate/, "Sweat"],
    [/turtle|shellfish|bivalve|hermit|clam|oyster|spike ball/, "Shell"],
    [/bird|pigeon|duck|owl|hawk|eagle|chick/, "Feather"],
    [/moth|butterfly/, "Powder"],
    [/worm|caterpillar|cocoon|pupa|\bbug\b/, "Thread"],
    [/\bgrass\b|flower|seed|bulb|\bleaf\b|bloom|blossom|flycatcher/, "Leaf"],
    [/rock|mineral|ore|\bstone\b|boulder|crystal|gem/, "Dust"],
    [/snake|serpent|cobra/, "Fang"],
    [/dragon/, "Scales"],
    [/fish|shark|\beel\b|goldfish/, "Scales"],
    [/spirit|shadow|ghost|phantom|wisp/, "Gas"],
    [/mushroom|fungus/, "Spores"],
    [/flame|ember|coal|lava|magma|volcano/, "Soot"],
    [/magnet|spark|lightning/, "Sparks"],
    [/poison|sludge|toxic|venom/, "Toxin"],
    [/symbol/, "Glyph"],
    [/dog|puppy|hound|wolf|fox|\bcat\b|kitten|bear|\bpig\b|swine|cow|buffalo|horse|\blion\b|tiger|leopard/, "Fur"],
    [/\bape\b|monkey/, "Sweat"],
    [/beetle|mantis|scorpion|spider|\bant\b|\bbee\b|wasp|crab|lobster/, "Claw"]
  ]
  rules.each { |pattern, part| return part if category =~ pattern }
  return "Sweat" if types.include?("FIGHTING")
  return "Leaf" if types.include?("GRASS")
  return "Soot" if types.include?("FIRE")
  return "Scales" if types.include?("WATER") || types.include?("DRAGON")
  return "Feather" if types.include?("FLYING") || shape =~ /Wing/
  return "Gas" if types.include?("GHOST")
  return "Sparks" if types.include?("ELECTRIC")
  return "Toxin" if types.include?("POISON")
  return "Thread" if types.include?("BUG")
  return "Dust" if types.include?("ROCK") || types.include?("GROUND")
  return "Shard" if types.include?("STEEL")
  return "Crystal" if types.include?("ICE")
  return "Fang" if types.include?("DARK")
  return "Tears" if types.include?("PSYCHIC")
  return "Powder" if types.include?("FAIRY")
  "Fur"
end

data = PokemonMaterialRules.load_pbs(ROOT)
families = PokemonMaterialRules.families(ROOT)
family_of = {}
families.each { |family| family[:members].each { |id| family_of[id] = family } }

official = PokemonMaterials::RECORDS.map do |item_id, name, origin, species, invented|
  next if invented || origin == :invented
  { id: item_id, name: name, origin: origin, species: species.dup, invented: false }
end
official.compact!

assigned = {}
dropped = []
official.each do |record|
  hits = record[:species].map { |id| family_of[id] }.compact.uniq
  if hits.length > 1
    warn "MATERIAL SPANS FAMILIES #{record[:id]} #{hits.map { |family| family[:base] }.inspect}"
  end
  family = hits.first
  if family.nil?
    dropped << record
    next
  end
  if assigned[family[:base]]
    dropped << record
    next
  end
  record[:species] = family[:members].dup
  assigned[family[:base]] = record
end

items_text = File.read(File.join(ROOT, "PBS/items.txt"), encoding: "UTF-8")
existing_ids = {}
items_text.scan(/^\[([A-Z0-9_]+)\]/) { |match| existing_ids[match[0]] = true }
items_text.scan(/^# Invented for this project, not from Scarlet\/Violet\.\r?\n\[([A-Z0-9_]+)\]/) do |match|
  existing_ids.delete(match[0])
end
official.each { |record| existing_ids[record[:id].to_s] = true }
dropped.each { |record| existing_ids.delete(record[:id].to_s) }

invented = []
families.each do |family|
  next if assigned[family[:base]]
  info = data[:species][family[:base]]
  part = part_for(info)
  name = "#{info[:name]} #{part}"
  item_id = item_id_for(name).to_sym
  if existing_ids[item_id.to_s] || official.any? { |record| record[:id] == item_id } || invented.any? { |record| record[:id] == item_id }
    raise "item id collision for #{name} (#{item_id})"
  end
  existing_ids[item_id.to_s] = true
  record = { id: item_id, name: name, origin: :invented, species: family[:members].dup, invented: true }
  invented << record
  assigned[family[:base]] = record
end

kept = official.reject { |record| dropped.include?(record) }
records = kept + invented

ruby_path = File.join(ROOT, "Plugins/Quest Journal/PokemonMaterials.rb")
lines = []
lines << "#==========================================================================="
lines << "# Scarlet/Violet TM materials, plus materials invented for evolution families"
lines << "# this game can battle that Scarlet/Violet never named."
lines << "# Official names follow Bulbapedia's TM Material list:"
lines << "# https://bulbapedia.bulbagarden.net/wiki/TM_Material"
lines << "# :base is the Paldea Pokédex, :teal_mask is Kitakami, :indigo_disk is Blueberry."
lines << "# :invented records are not from Scarlet/Violet. Species lists are the full"
lines << "# PBS evolution family (see PokemonMaterialRules)."
lines << "# No per-item icon except GIMMIGHOULCOIN; the rest use Graphics/Items/000.png."
lines << "#==========================================================================="
lines << "module PokemonMaterials"
lines << '  STANDARD_DESCRIPTION = "Material accidentally dropped by a Pokémon. It can be used to make TMs."'
lines << '  GIMMIGHOUL_DESCRIPTION = "Material accidentally dropped by a Pokémon. It seems that Gimmighoul treasure and hoard these."'
lines << ""
lines << "  # [id, name, origin, species, invented]"
lines << "  RECORDS = ["
records.each do |record|
  species = record[:species].map { |id| ":#{id}" }.join(", ")
  if record[:invented]
    lines << "    # Invented for this project, not from Scarlet/Violet."
  end
  lines << "    [:#{record[:id]}, \"#{record[:name]}\", :#{record[:origin]}, [#{species}], #{record[:invented]}],"
end
lines << "  ].freeze"
lines << ""
lines << "  # Bulbapedia source species with no matching species id in this project."
lines << "  OMITTED_SPECIES = {"
lines << "    # none"
lines << "  }.freeze"
lines << ""
lines << "  BY_ITEM = {}"
lines << "  BY_SPECIES = {}"
lines << "  RECORDS.each do |item_id, name, origin, species, invented|"
lines << "    invented = false if invented.nil?"
lines << "    BY_ITEM[item_id] = { name: name, origin: origin, species: species, invented: invented }"
lines << "    species.each do |sp|"
lines << "      BY_SPECIES[sp] ||= []"
lines << "      BY_SPECIES[sp].push(item_id) unless BY_SPECIES[sp].include?(item_id)"
lines << "    end"
lines << "  end"
lines << "  BY_ITEM.freeze"
lines << "  BY_SPECIES.each_value(&:freeze)"
lines << "  BY_SPECIES.freeze"
lines << ""
lines << "  def self.items_for_species(species)"
lines << "    return [] if species.nil?"
lines << "    BY_SPECIES[species.to_sym] || []"
lines << "  end"
lines << ""
lines << "  def self.description_for(item_id)"
lines << "    return GIMMIGHOUL_DESCRIPTION if item_id.to_sym == :GIMMIGHOULCOIN"
lines << "    STANDARD_DESCRIPTION"
lines << "  end"
lines << "end"
lines << ""
File.write(ruby_path, lines.join("\n"))

items_path = File.join(ROOT, "PBS/items.txt")
items = File.read(items_path, encoding: "UTF-8")
items.gsub!(/^#-------------------------------\r?\n# Invented for this project, not from Scarlet\/Violet\.\r?\n\[[A-Z0-9_]+\]\r?\n(?:.*\r?\n)*?Description = .*\r?\n/, "")
dropped.each do |record|
  items.sub!(/^#-------------------------------\r?\n\[#{record[:id]}\]\r?\n(?:.*\r?\n)*?Description = .*\r?\n/, "")
end
block = []
invented.each do |record|
  block << "#-------------------------------"
  block << "# Invented for this project, not from Scarlet/Violet."
  block << "[#{record[:id]}]"
  block << "Name = #{record[:name]}"
  block << "NamePlural = #{plural_name(record[:name])}"
  block << "Pocket = 9"
  block << "Price = 0"
  block << "SellPrice = 0"
  block << "Flags = KeyItem"
  block << "ShowQuantity = true"
  block << "Description = Material accidentally dropped by a Pokémon. It can be used to make TMs."
end
unless items.sub!(/(\[DURALUDONTARNISH\]\r?\n(?:.*\r?\n)*?Description = .*\r?\n)/, "\\1" + block.join("\n") + "\n")
  raise "could not find the end of the S/V material items"
end
File.write(items_path, items)

puts "official kept #{kept.length}"
puts "dropped #{dropped.map { |record| record[:id] }.join(", ")}"
puts "invented #{invented.length}"
puts "total #{records.length}"
puts "families #{families.length}"
sample = invented.select { |record| %w[Rattata Zubat Machop Bulbasaur Charmander Squirtle Unown].include?(record[:name].split(" ").first) }
puts "samples:"
sample.each { |record| puts "  #{record[:name]} -> #{record[:species].join(", ")}" }
puts "teddiursa #{assigned[:TEDDIURSA][:id]} #{assigned[:TEDDIURSA][:species].join(", ")}"
puts "stantler #{assigned[:STANTLER][:id]} #{assigned[:STANTLER][:species].join(", ")}"
puts "sneasel #{assigned[:SNEASEL][:id]} #{assigned[:SNEASEL][:species].join(", ")}"
puts "eevee #{assigned[:EEVEE][:id]} #{assigned[:EEVEE][:species].length}"
