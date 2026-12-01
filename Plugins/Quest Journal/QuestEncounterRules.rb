#===============================================================================
# Wild-encounter boosts for active quest objectives.
#
# A quest boosts a species while it is active and an objective that needs that
# species is still short of its count:
#   * collect_material — the species that drop the item (PokemonMaterials), or
#     encounter_boost[:species] when the quest names them
#   * defeat_wild — the species named on that objective
#
# Where it applies
#   maps: encounter_boost[:maps], or the quest's :area_maps
#   encounter types: encounter_boost[:encounter_types] (or :types), default :land
#     (tall grass). A symbol matches either the encounter type id (:Land) or
#     its category (:land).
#   chance: encounter_boost[:chance], default 75 (percent)
#
# Several quests on the same map
#   Species are grouped. Two quests that boost the same species use the higher
#   requested chance, not the sum. Different species each keep their chance.
#   If those chances add up to more than 75, they are scaled down so the total
#   boosted chance is 75 and the rest of the roll stays on the map's normal
#   table. They are not scaled up when the total is already under 75.
#
#   One quest at 75% -> that species 75%, normal table 25%.
#   Two species at 75% each -> 37.5% and 37.5%, normal table 25%.
#   50% and 75% -> 30% and 45% (weights 50 and 75, scaled onto a 75 cap).
#   20% and 20% -> 20% and 20%, normal table 60%.
#
# The boost stops on its own once every collect_material / defeat_wild count
# on that quest is met, and once the quest is turned in (it is no longer active).
# A boosted species is used even when it is absent from the map's encounter
# table. Its level is then rolled across that table's min and max for the
# encounter type. If the species is already on the table, the level comes from
# one of its own slots.
#===============================================================================
module QuestEncounterRules
  DEFAULT_BOOST_CHANCE = 75
  BOOST_CAP = 75

  # entries: hashes with :species and :chance (percent). See the comment above.
  def self.combine_boosts(entries, cap = BOOST_CAP)
    weights = {}
    (entries || []).each do |entry|
      next if !entry
      species = entry[:species] || entry["species"]
      chance = entry[:chance] || entry["chance"]
      next if species.nil?
      chance = chance.to_f
      next if chance <= 0
      species = species.to_sym
      weights[species] = chance if !weights[species] || chance > weights[species]
    end
    return [] if weights.empty?

    sum = 0.0
    weights.each_value { |weight| sum += weight }
    scale = (sum > cap) ? (cap.to_f / sum) : 1.0
    weights.map { |species, weight| { species: species, chance: weight * scale } }
  end
end
