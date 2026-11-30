#===============================================================================
# Collect-from-the-wild objectives.
#
# collect_material: { item: :POOCHYENAFANG, count: 8 }
#   or an array of those hashes.
#   While the quest is active and the bag holds fewer than count, fainting a
#   wild Pokémon that drops that item (PokemonMaterials) adds one, up to the
#   highest active count for that item. The turn-in removes them via on_complete.
#
# defeat_wild: { species: :POOCHYENA, count: 4 }
#   or species: [:A, :B]. Progress is quest_counters[quest_id], capped at count.
#
# encounter_boost: { species: [:POOCHYENA], maps: [76], encounter_types: [:land], chance: 75 }
#   All keys optional. See QuestEncounterRules.
#===============================================================================

module QuestJournal
  def self.objective_hashes(raw)
    return [] if raw.nil?
    list = raw.is_a?(Array) ? raw : [raw]
    list.select { |row| row.is_a?(Hash) }
  end

  def self.collect_material_specs(entry)
    out = []
    objective_hashes(entry && entry[:collect_material]).each do |row|
      item = row[:item] || row[:id]
      count = (row[:count] || row[:amount] || 1).to_i
      next if item.nil? || count < 1
      out.push({ item: item.to_sym, count: count })
    end
    out
  end

  def self.defeat_wild_specs(entry)
    out = []
    objective_hashes(entry && entry[:defeat_wild]).each do |row|
      species = row[:species] || row[:species_list]
      species = species.is_a?(Array) ? species.flatten : [species]
      species = species.compact.map { |sp| sp.to_sym }
      count = (row[:count] || 1).to_i
      next if species.empty? || count < 1
      out.push({ species: species, count: count })
    end
    out
  end

  def self.material_have(item_id)
    return 0 if !$bag
    $bag.quantity(item_id)
  end

  def self.wild_defeat_count(quest_id)
    pbQuestEnsureGlobals
    $PokemonGlobal.quest_counters ||= {}
    $PokemonGlobal.quest_counters[quest_id].to_i
  end

  def self.material_display_name(item_id)
    if defined?(GameData::Item)
      item = GameData::Item.try_get(item_id)
      return item.name if item
    end
    rec = defined?(PokemonMaterials) ? PokemonMaterials::BY_ITEM[item_id.to_sym] : nil
    rec ? rec[:name] : item_id.to_s
  end

  def self.turnin_name(quest_id)
    ent = DEFINITIONS[quest_id]
    return "" if !ent || !ent[:turnin]
    value = ent[:turnin]
    (value.respond_to?(:call) ? value.call : value).to_s
  end

  def self.active_material_cap(item_id)
    item_id = item_id.to_sym
    cap = 0
    DEFINITIONS.each do |quest_id, entry|
      next unless pbQuestActive?(quest_id)
      collect_material_specs(entry).each do |spec|
        next unless spec[:item] == item_id
        cap = spec[:count] if spec[:count] > cap
      end
    end
    cap
  end

  # Species still needed by this quest. An explicit encounter_boost species list
  # replaces the material's full drop line (so one target can take the whole
  # boost instead of sharing it with the rest of the evolution line).
  def self.pending_boost_species(quest_id, entry, boost)
    collect_open = collect_material_specs(entry).select do |spec|
      material_have(spec[:item]) < spec[:count]
    end
    defeat_open = defeat_wild_specs(entry).select do |spec|
      wild_defeat_count(quest_id) < spec[:count]
    end
    return [] if collect_open.empty? && defeat_open.empty?

    if boost[:species]
      raw = boost[:species].is_a?(Array) ? boost[:species] : [boost[:species]]
      return raw.flatten.compact.map { |sp| sp.to_sym }.uniq
    end

    species = []
    if defined?(PokemonMaterials)
      collect_open.each do |spec|
        rec = PokemonMaterials::BY_ITEM[spec[:item]]
        species.concat(rec[:species]) if rec
      end
    end
    defeat_open.each { |spec| species.concat(spec[:species]) }
    species.map { |sp| sp.to_sym }.uniq
  end

  def self.encounter_type_allowed?(allowed, enc_id, type_obj)
    allowed.each do |flag|
      sym = flag.to_sym
      return true if sym == enc_id.to_sym
      if type_obj
        return true if sym == type_obj.id || sym == type_obj.type
        return true if sym == :tall_grass && type_obj.type == :land
      elsif [:land, :tall_grass].include?(sym)
        land_ids = [:Land, :LandDay, :LandNight, :LandMorning, :LandAfternoon, :LandEvening]
        return true if land_ids.include?(enc_id.to_sym)
      end
    end
    false
  end

  # Combined boost table for this map and encounter type. See QuestEncounterRules.
  def self.pending_encounter_boosts(map_id, encounter_type)
    type_obj = nil
    if defined?(GameData::EncounterType)
      type_obj = GameData::EncounterType.try_get(encounter_type)
    end
    entries = []
    DEFINITIONS.each do |quest_id, entry|
      next unless pbQuestActive?(quest_id)
      boost = entry[:encounter_boost].is_a?(Hash) ? entry[:encounter_boost] : {}
      maps = boost[:maps] || entry[:area_maps] || []
      maps = maps.is_a?(Array) ? maps : [maps]
      next unless maps.map { |mid| mid.to_i }.include?(map_id.to_i)
      types = boost[:encounter_types] || boost[:types] || [:land]
      types = types.is_a?(Array) ? types : [types]
      next unless encounter_type_allowed?(types, encounter_type, type_obj)
      chance = boost.key?(:chance) ? boost[:chance].to_f : QuestEncounterRules::DEFAULT_BOOST_CHANCE
      next if chance <= 0
      pending_boost_species(quest_id, entry, boost).each do |species|
        entries.push({ species: species, chance: chance, quest_id: quest_id })
      end
    end
    QuestEncounterRules.combine_boosts(entries)
  end

  def self.boosted_wild_level(map_id, enc_type, species)
    version = ($PokemonGlobal && $PokemonGlobal.respond_to?(:encounter_version)) ? $PokemonGlobal.encounter_version.to_i : 0
    data = (defined?(GameData::Encounter) ? GameData::Encounter.get(map_id, version) : nil) rescue nil
    list = (data && data.types) ? data.types[enc_type] : nil
    return 1 if !list || list.empty?
    matches = list.select { |enc| enc[1] == species }
    if matches.empty?
      min_level = list.map { |enc| enc[2] }.min
      max_level = list.map { |enc| enc[3] }.max
      return rand(min_level..max_level)
    end
    slot = matches[rand(matches.length)]
    rand(slot[2]..slot[3])
  end

  def self.record_defeat_wild_progress(species)
    pbQuestEnsureGlobals
    $PokemonGlobal.quest_counters ||= {}
    DEFINITIONS.each do |quest_id, entry|
      next unless pbQuestActive?(quest_id)
      specs = defeat_wild_specs(entry)
      next if specs.empty?
      next unless specs.any? { |spec| spec[:species].include?(species) }
      cap = specs.map { |spec| spec[:count] }.max
      prev = $PokemonGlobal.quest_counters[quest_id].to_i
      next if prev >= cap
      $PokemonGlobal.quest_counters[quest_id] = prev + 1
      next unless $PokemonGlobal.quest_counters[quest_id] >= cap
      who = turnin_name(quest_id)
      pbMessage(_INTL("That's enough. Return to {1}.", who)) if who && !who.empty?
    end
  end

  def self.notify_material_cap(item_id, have, label)
    item_id = item_id.to_sym
    DEFINITIONS.each do |quest_id, entry|
      next unless pbQuestActive?(quest_id)
      collect_material_specs(entry).each do |spec|
        next unless spec[:item] == item_id && have == spec[:count]
        who = turnin_name(quest_id)
        pbMessage(_INTL("That's enough {1}. Return to {2}.", label, who)) if who && !who.empty?
      end
    end
  end

  # One material per fainted wild Pokémon, capped at the active objective count.
  def self.award_material_for_wild_defeat(species)
    return if species.nil?
    species = species.to_sym
    record_defeat_wild_progress(species)
    return if !$bag || !defined?(PokemonMaterials)
    PokemonMaterials.items_for_species(species).each do |item_id|
      cap = active_material_cap(item_id)
      next if cap < 1
      have = $bag.quantity(item_id)
      next if have >= cap
      next unless give_quest_item(item_id, 1)
      label = material_display_name(item_id)
      article = (label =~ /\A[aeiou]/i) ? "an" : "a"
      pbMessage(_INTL("You obtained {1} {2}!", article, label))
      notify_material_cap(item_id, have + 1, label)
    end
  end

  def self.pending_wild_defeats
    @pending_wild_defeats
  end

  def self.pending_wild_defeats=(value)
    @pending_wild_defeats = value
  end
end

# Fainted wild Pokémon (not catches, not trainer battles). Messages wait until
# :on_end_battle, which is the same point evolutions are announced.
class Battle
  unless method_defined?(:quest_materials_pbStartBattle)
    alias quest_materials_pbStartBattle pbStartBattle
  end

  def pbStartBattle
    QuestJournal.pending_wild_defeats = nil
    decision = quest_materials_pbStartBattle
    if wildBattle? && decision == 1
      defeated = []
      pbParty(1).each do |pkmn|
        next if !pkmn || !pkmn.fainted?
        defeated.push(pkmn.species)
      end
      QuestJournal.pending_wild_defeats = defeated unless defeated.empty?
    end
    decision
  end
end

EventHandlers.add(:on_end_battle, :quest_material_drops,
  proc { |_decision, _can_lose|
    list = QuestJournal.pending_wild_defeats
    QuestJournal.pending_wild_defeats = nil
    next if !list
    list.each { |species| QuestJournal.award_material_for_wild_defeat(species) }
  }
)

EventHandlers.add(:on_wild_species_chosen, :quest_encounter_boost,
  proc { |encounter|
    next if !encounter || !$game_map || !$game_temp
    enc_type = $game_temp.encounter_type
    next if !enc_type
    radar = $game_temp.poke_radar_data
    next if radar && radar[2].to_i > 0
    combined = QuestJournal.pending_encounter_boosts($game_map.map_id, enc_type)
    next if combined.empty?
    roll = rand(10_000)
    cursor = 0
    chosen = nil
    combined.each do |row|
      cursor += (row[:chance] * 100).round
      if roll < cursor
        chosen = row[:species]
        break
      end
    end
    next if !chosen
    next if defined?(GameData::Species) && !GameData::Species.exists?(chosen)
    encounter[0] = chosen
    encounter[1] = QuestJournal.boosted_wild_level($game_map.map_id, enc_type, chosen)
  }
)
