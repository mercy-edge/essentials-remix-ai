#!/usr/bin/env ruby
# Checks Scarlet/Violet TM materials, the wild-drop quest rules, and
# Eagan Peltskinner's Wolves Across the Border quest.
# Run from the repo root: ruby tools/check_pokemon_materials.rb

require "English"

ROOT = File.expand_path("..", __dir__)
$errors = []

def fail(msg)
  $errors << msg
end

def read(rel)
  path = File.join(ROOT, rel)
  unless File.file?(path)
    fail("missing #{rel}")
    return ""
  end
  File.read(path, encoding: "UTF-8")
end

def load_species_ids(*rels)
  ids = {}
  rels.each do |rel|
    read(rel).scan(/^\[([A-Za-z0-9]+)\]/).each { |m| ids[m[0].to_sym] = rel }
  end
  ids
end

def parse_items(text)
  items = {}
  current = nil
  text.each_line do |line|
    line = line.strip
    if line =~ /^\[([A-Z0-9_]+)\]$/
      current = $1.to_sym
      items[current] = {}
      next
    end
    next unless current && line =~ /^(\w+)\s*=\s*(.*)$/
    items[current][$1] = $2
  end
  items
end

load File.join(ROOT, "Plugins/Quest Journal/PokemonMaterialRules.rb")
load File.join(ROOT, "Plugins/Quest Journal/PokemonMaterials.rb")
load File.join(ROOT, "Plugins/Quest Journal/QuestEncounterRules.rb")

items = parse_items(read("PBS/items.txt"))
species_ids = load_species_ids("PBS/pokemon.txt", "PBS/pokemon_base_Gen_9_Pack.txt")
quest = read("Plugins/Quest Journal/QuestJournal.rb")
northshire = read("Plugins/NorthshireAbbey/NorthshireAbbey_Events.rb")
rules = read("Plugins/Quest Journal/QuestEncounterRules.rb")
wild = read("Plugins/Quest Journal/QuestWildObjectives.rb")
encounters = read("PBS/encounters.txt")
tracker = read("ContentTracker/Quests.csv")

materials_src = read("Plugins/Quest Journal/PokemonMaterials.rb")
items_src = read("PBS/items.txt")
invented_note = "Invented for this project, not from Scarlet/Violet."

counts = Hash.new(0)
PokemonMaterials::RECORDS.each do |item_id, name, origin, species, invented|
  invented = false if invented.nil?
  counts[origin] += 1
  fail("#{item_id} is not a symbol") unless item_id.is_a?(Symbol)
  fail("#{item_id} has a blank name") if name.to_s.strip.empty?
  allowed_origins = [:base, :teal_mask, :indigo_disk, :invented]
  fail("#{item_id} origin #{origin.inspect} is not an allowed origin") unless allowed_origins.include?(origin)
  if invented
    fail("#{item_id} is invented but origin is #{origin}") unless origin == :invented
    fail("#{item_id} is missing the invented comment in PokemonMaterials.rb") unless
      materials_src =~ /# #{Regexp.escape(invented_note)}\n\s+\[:#{item_id},/
    fail("#{item_id} is missing the invented comment in PBS/items.txt") unless
      items_src =~ /# #{Regexp.escape(invented_note)}\n\[#{item_id}\]/
  else
    fail("#{item_id} is marked invented without the flag") if origin == :invented
  end

  section = items[item_id]
  if section.nil?
    fail("PBS/items.txt is missing [#{item_id}]")
  else
    fail("#{item_id} Name is #{section['Name'].inspect}, expected #{name.inspect}") if section["Name"] != name
    fail("#{item_id} Pocket is #{section['Pocket'].inspect}, expected 9") if section["Pocket"] != "9"
    fail("#{item_id} Price is #{section['Price'].inspect}, expected 0") if section["Price"] != "0"
    fail("#{item_id} SellPrice is #{section['SellPrice'].inspect}, expected 0") if section["SellPrice"] != "0"
    fail("#{item_id} is missing Flags = KeyItem") unless section["Flags"].to_s.split(",").map(&:strip).include?("KeyItem")
    fail("#{item_id} ShowQuantity is not true") if section["ShowQuantity"] != "true"
    expected = PokemonMaterials.description_for(item_id)
    fail("#{item_id} description does not match the S/V material text") if section["Description"] != expected
    fail("#{item_id} NamePlural is blank") if section["NamePlural"].to_s.strip.empty?
  end

  if species.nil? || species.empty?
    fail("#{item_id} does not map to any species")
  else
    species.each do |sp|
      fail("#{item_id} maps to #{sp}, which is not in PBS/pokemon.txt or PBS/pokemon_base_Gen_9_Pack.txt") unless species_ids[sp]
    end
  end
end

ids = PokemonMaterials::RECORDS.map { |row| row[0] }
fail("duplicate material ids: #{ids.select { |i| ids.count(i) > 1 }.uniq.join(', ')}") if ids.uniq.length != ids.length

icon = File.join(ROOT, "Graphics/Items/000.png")
fail("placeholder icon Graphics/Items/000.png is missing") unless File.file?(icon)
real_icons = ids.count { |item_id| File.file?(File.join(ROOT, "Graphics/Items/#{item_id}.png")) }

# Encounter boost math. See QuestEncounterRules.
def chances(entries)
  QuestEncounterRules.combine_boosts(entries).map { |row| [row[:species], row[:chance]] }.sort_by { |sp, _| sp.to_s }
end

def assert_chances(label, entries, expected)
  got = chances(entries)
  exp = expected.sort_by { |sp, _| sp.to_s }
  return if got == exp
  fail("#{label}: got #{got.inspect}, expected #{exp.inspect}")
end

assert_chances("one quest at 75", [{ species: :POOCHYENA, chance: 75 }], [[:POOCHYENA, 75.0]])
assert_chances("two species share a 75 cap",
               [{ species: :POOCHYENA, chance: 75 }, { species: :RATTATA, chance: 75 }],
               [[:POOCHYENA, 37.5], [:RATTATA, 37.5]])
assert_chances("50 and 75 scale onto the cap",
               [{ species: :POOCHYENA, chance: 50 }, { species: :RATTATA, chance: 75 }],
               [[:POOCHYENA, 30.0], [:RATTATA, 45.0]])
assert_chances("under the cap is not scaled up",
               [{ species: :POOCHYENA, chance: 20 }, { species: :RATTATA, chance: 20 }],
               [[:POOCHYENA, 20.0], [:RATTATA, 20.0]])
assert_chances("same species keeps the higher chance",
               [{ species: :POOCHYENA, chance: 75 }, { species: :POOCHYENA, chance: 40 }],
               [[:POOCHYENA, 75.0]])
fail("combine_boosts should return [] for no entries") unless QuestEncounterRules.combine_boosts([]).empty?
fail("default boost chance is not 75") unless QuestEncounterRules::DEFAULT_BOOST_CHANCE == 75
fail("boost cap is not 75") unless QuestEncounterRules::BOOST_CAP == 75
fail("QuestEncounterRules does not document the 75 cap") unless rules.include?("boosted chance is 75")
fail("wild drop hook is missing :on_end_battle") unless wild.include?(":on_end_battle")
fail("wild drop hook does not require a faint") unless wild.include?("fainted?")
fail("encounter boost hook is missing :on_wild_species_chosen") unless wild.include?(":on_wild_species_chosen")
fail("boost does not turn off when the objective count is met") unless wild.include?("material_have(spec[:item]) < spec[:count]")

unless quest.include?("ID_WOLVES_ACROSS_THE_BORDER = 17")
  fail("quest 17 constant is missing")
end
unless quest.include?("collect_material: { item: :POOCHYENAFANG, count: POOCHYENA_FANG_REQUIRED }")
  fail("Eagan's quest does not collect :POOCHYENAFANG")
end
unless quest.include?("POOCHYENA_FANG_REQUIRED = 8")
  fail("Poochyena Fang objective count is not 8")
end
unless quest.include?("species: [:POOCHYENA]") && quest.include?("chance: 75") && quest.include?("area_maps: [76]")
  fail("Eagan's encounter boost is not 75% Poochyena on map 76")
end
unless quest.include?("completion_party_exp: 85") && quest.include?("completion_money: 40") &&
       quest.include?("completion_items: [[:POTION, 3]]")
  fail("Eagan's rewards are not 85 Exp, $40, and 3 Potions")
end
unless quest.include?("when ID_BROTHERHOOD_OF_THIEVES, ID_WOLVES_ACROSS_THE_BORDER")
  fail("Wolves Across the Border is not gated like Brotherhood of Thieves (after A Threat Within)")
end
unless quest.include?("take_quest_item(:POOCHYENAFANG, QuestJournal::POOCHYENA_FANG_REQUIRED)")
  fail("turn-in does not remove the Poochyena Fangs")
end

unless northshire.include?("when :eagan_peltskinner then eagan_peltskinner") &&
       northshire.include?("def self.eagan_peltskinner")
  fail("NorthshireAbbeyEvents.run(:eagan_peltskinner) is not wired")
end

require "json"
map = JSON.parse(File.read(File.join(ROOT, "PBS/MapEvents/map076.json"), encoding: "UTF-8"))
eagan = map.dig("events", "276")
if eagan.nil?
  fail("map 076 has no event 276 for Eagan Peltskinner")
else
  fail("event 276 is #{eagan['name'].inspect}") if eagan["name"] != "Eagan Peltskinner"
  fail("Eagan is at (#{eagan['x']}, #{eagan['y']}), expected (30, 19) by the east exit") unless eagan["x"] == 30 && eagan["y"] == 19
  script = eagan["pages"].to_s
  fail("Eagan's event does not call NorthshireAbbeyEvents.run(:eagan_peltskinner)") unless
    script.include?("NorthshireAbbeyEvents.run(:eagan_peltskinner)")
end

abbey = encounters[/\[076\].*?(?=^\[|\z)/m]
fail("PBS/encounters.txt has no [076] Northshire Abbey table") if abbey.nil? || abbey !~ /^Land,/
fail("Northshire Abbey land table has no level range") if abbey && abbey !~ /,\d+,\d+/

unless tracker.include?("17,ID_WOLVES_ACROSS_THE_BORDER,Wolves Across the Border")
  fail("ContentTracker/Quests.csv is missing quest 17")
end

fang = PokemonMaterials::BY_ITEM[:POOCHYENAFANG]
fail("POOCHYENAFANG is missing from the material map") if fang.nil?
if fang
  fail("Poochyena Fang species are #{fang[:species].inspect}") unless fang[:species].sort == [:MIGHTYENA, :POOCHYENA]
  fail("Poochyena Fang was not filed under the Kitakami / Teal Mask section") unless fang[:origin] == :teal_mask
end

pbs = PokemonMaterialRules.load_pbs(ROOT)
families = PokemonMaterialRules.families(ROOT)
owner = Hash.new { |hash, key| hash[key] = [] }
PokemonMaterials::RECORDS.each do |item_id, _name, _origin, species, _invented|
  species.each { |sp| owner[sp] << item_id }
end

category_counts = Hash.new(0)
covered = 0
excluded_present = 0
pbs[:species].each_key do |sp|
  category = PokemonMaterialRules.category_for(sp)
  if category
    excluded_present += 1
    category_counts[category] += 1
    fail("#{sp} is excluded (#{category}) but maps to #{owner[sp].join(', ')}") unless owner[sp].empty?
  else
    covered += 1
    if owner[sp].length != 1
      fail("#{sp} maps to #{owner[sp].length} materials (#{owner[sp].join(', ')})")
    end
  end
end

families.each do |family|
  owners = family[:members].flat_map { |sp| owner[sp] }.uniq
  if owners.length != 1
    fail("family #{family[:base]} maps to #{owners.inspect}")
    next
  end
  listed = PokemonMaterials::BY_ITEM[owners[0]][:species]
  next if listed.sort == family[:members].sort
  fail("#{owners[0]} does not list the full family of #{family[:base]}")
end

%i[BULBASAUR CHARMANDER SQUIRTLE SPRIGATITO FUECOCO QUAXLY UNOWN KABUTO AERODACTYL].each do |sp|
  fail("#{sp} should have a material") if owner[sp].length != 1
end
%i[TYPENULL SILVALLY MEW NIHILEGO GREATTUSK MEWTWO].each do |sp|
  next unless pbs[:species][sp]
  fail("#{sp} should be excluded") unless PokemonMaterialRules.excluded?(sp)
  fail("#{sp} still has a material") unless owner[sp].empty?
end

omitted = PokemonMaterials::OMITTED_SPECIES
skipped = omitted.reject { |_id, names| names.nil? || names.empty? }

if $errors.empty?
  puts "Pokemon material check OK"
  puts "  total materials: #{PokemonMaterials::RECORDS.length}"
  puts "  base game (Paldea Pokédex): #{counts[:base]}"
  puts "  The Teal Mask (Kitakami Pokédex): #{counts[:teal_mask]}"
  puts "  The Indigo Disk (Blueberry Pokédex): #{counts[:indigo_disk]}"
  puts "  invented for this project: #{counts[:invented]}"
  puts "  species covered: #{covered}"
  puts "  species excluded: #{excluded_present}"
  puts "  species total: #{pbs[:species].length}"
  PokemonMaterialRules::EXCLUSIONS.each do |category, list|
    present = list.count { |id| pbs[:species][id] }
    puts "  exclusion #{category}: #{present} in this game (#{list.length} on the list)"
  end
  puts "  skipped materials: none"
  if skipped.empty?
    puts "  source species left unmapped: none"
  else
    skipped.each { |item_id, names| puts "  #{item_id} unmapped species: #{names.join(', ')}" }
  end
  puts "  per-item icons: #{real_icons} (the rest use Graphics/Items/000.png)"
  puts "  quest 17 Wolves Across the Border: 8 Poochyena Fang, 85 Exp, $40, 3 Potions"
  puts "  encounter boost: 75% Poochyena on map 76 land, shared cap when several quests overlap"
else
  puts "VALIDATION FAILED:"
  $errors.each { |err| puts "  - #{err}" }
  exit 1
end
