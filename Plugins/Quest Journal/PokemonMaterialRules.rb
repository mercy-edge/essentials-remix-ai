#===============================================================================
# Evolution families and who may drop a TM material.
#
# Families come from PBS Evolutions lines (pokemon.txt, pokemon_forms.txt,
# pokemon_base_Gen_9_Pack.txt, pokemon_forms_Gen_9_Pack.txt). Each line is
# walked in both directions, so a baby, a branch, and a regional evolution
# land in one family. Branched lines stay one family: Eevee and every
# Eeveelution share Eevee Fur; Wurmple covers Silcoon and Cascoon; Tyrogue
# covers all three Hitmons; Nidoran♀ and Nidoran♂ stay separate because PBS
# never connects them.
#
# EXTRA_EVOLUTION_EDGES are species this project has, on the official line,
# whose Evolutions field was never written. Without them Ursaluna, Wyrdeer,
# and the other cross-gen evolutions below would be families of one.
#
# EXCLUSIONS never receive a material. Starters, fossils, and Unown are not
# on this list.
#===============================================================================
module PokemonMaterialRules
  PBS_FILES = [
    "PBS/pokemon.txt",
    "PBS/pokemon_forms.txt",
    "PBS/pokemon_base_Gen_9_Pack.txt",
    "PBS/pokemon_forms_Gen_9_Pack.txt"
  ].freeze

  # [prevolution, evolution] missing from PBS Evolutions.
  EXTRA_EVOLUTION_EDGES = [
    [:URSARING, :URSALUNA],
    [:STANTLER, :WYRDEER],
    [:PRIMEAPE, :ANNIHILAPE],
    [:SCYTHER, :KLEAVOR],
    [:GIRAFARIG, :FARIGIRAF],
    [:DUNSPARCE, :DUDUNSPARCE],
    [:BISHARP, :KINGAMBIT],
    [:APPLIN, :DIPPLIN],
    [:DURALUDON, :ARCHALUDON]
  ].freeze

  EXCLUSIONS = {
    legendary: %i[
      MEWTWO LUGIA HOOH KYOGRE GROUDON RAYQUAZA DIALGA PALKIA GIRATINA
      RESHIRAM ZEKROM KYUREM XERNEAS YVELTAL ZYGARDE COSMOG COSMOEM
      SOLGALEO LUNALA NECROZMA ZACIAN ZAMAZENTA ETERNATUS CALYREX
      KORAIDON MIRAIDON TERAPAGOS
    ],
    sub_legendary: %i[
      ARTICUNO ZAPDOS MOLTRES RAIKOU ENTEI SUICUNE REGIROCK REGICE REGISTEEL
      LATIAS LATIOS UXIE MESPRIT AZELF HEATRAN REGIGIGAS CRESSELIA
      COBALION TERRAKION VIRIZION TORNADUS THUNDURUS LANDORUS ENAMORUS
      TYPENULL SILVALLY TAPUKOKO TAPULELE TAPUBULU TAPUFINI KUBFU URSHIFU
      REGIELEKI REGIDRAGO GLASTRIER SPECTRIER WOCHIEN CHIENPAO TINGLU CHIYU
      OKIDOGI MUNKIDORI FEZANDIPITI OGERPON
    ],
    mythical: %i[
      MEW CELEBI JIRACHI DEOXYS PHIONE MANAPHY DARKRAI SHAYMIN ARCEUS
      VICTINI KELDEO MELOETTA GENESECT DIANCIE HOOPA VOLCANION MAGEARNA
      MARSHADOW ZERAORA MELTAN MELMETAL ZARUDE PECHARUNT
    ],
    ultra_beast: %i[
      NIHILEGO BUZZWOLE PHEROMOSA XURKITREE CELESTEELA KARTANA GUZZLORD
      POIPOLE NAGANADEL STAKATAKA BLACEPHALON
    ],
    paradox: %i[
      GREATTUSK SCREAMTAIL BRUTEBONNET FLUTTERMANE SLITHERWING SANDYSHOCKS
      ROARINGMOON WALKINGWAKE GOUGINGFIRE RAGINGBOLT IRONTREADS IRONBUNDLE
      IRONHANDS IRONJUGULIS IRONMOTH IRONTHORNS IRONVALIANT IRONLEAVES
      IRONBOULDER IRONCROWN
    ]
  }.freeze

  def self.category_for(species)
    species = species.to_sym
    EXCLUSIONS.each { |category, list| return category if list.include?(species) }
    nil
  end

  def self.excluded?(species)
    !category_for(species).nil?
  end

  def self.load_pbs(root)
    species = {}
    order = []
    edges = []
    PBS_FILES.each do |rel|
      path = File.join(root, rel)
      next unless File.file?(path)
      current = nil
      File.foreach(path, encoding: "UTF-8") do |line|
        line = line.strip
        if line =~ /^\[([A-Za-z0-9]+)(?:,\d+)?\]$/
          current = $1.to_sym
          unless species[current]
            species[current] = { name: nil, types: [], category: "", shape: "" }
            order << current
          end
          next
        end
        next unless current
        info = species[current]
        if line =~ /^Name = (.*)$/ && info[:name].nil?
          info[:name] = $1
        elsif line =~ /^Types = (.*)$/ && info[:types].empty?
          info[:types] = $1.split(",").map(&:strip)
        elsif line =~ /^Category = (.*)$/ && info[:category].empty?
          info[:category] = $1
        elsif line =~ /^Shape = (.*)$/ && info[:shape].empty?
          info[:shape] = $1
        elsif line =~ /^Evolutions = (.*)$/
          tokens = $1.split(",", -1).map(&:strip)
          index = 0
          while index < tokens.length
            dest = tokens[index]
            break if dest.nil? || dest.empty?
            edges << [current, dest.to_sym]
            index += 3
          end
        end
      end
    end
    EXTRA_EVOLUTION_EDGES.each do |from, to|
      edges << [from, to] if species[from] && species[to]
    end
    { species: species, order: order, edges: edges }
  end

  # Non-excluded connected families. Each hash is :base and :members
  # (base first, then a walk of the evolutions).
  def self.families(root)
    data = load_pbs(root)
    species = data[:species]
    order_index = {}
    data[:order].each_with_index { |id, index| order_index[id] = index }
    parent = {}
    species.each_key { |id| parent[id] = id }
    find = nil
    find = lambda do |id|
      parent[id] = find.call(parent[id]) if parent[id] != id
      parent[id]
    end
    union = lambda do |left, right|
      return unless parent[left] && parent[right]
      root_left = find.call(left)
      root_right = find.call(right)
      parent[root_right] = root_left if root_left != root_right
    end
    data[:edges].each { |from, to| union.call(from, to) if species[to] }

    groups = Hash.new { |hash, key| hash[key] = [] }
    species.each_key { |id| groups[find.call(id)] << id }

    children = Hash.new { |hash, key| hash[key] = [] }
    incoming = Hash.new { |hash, key| hash[key] = [] }
    data[:edges].each do |from, to|
      next unless species[to]
      children[from] << to unless children[from].include?(to)
      incoming[to] << from unless incoming[to].include?(from)
    end

    families = []
    groups.each_value do |members|
      kept = members.reject { |id| excluded?(id) }
      next if kept.empty?
      kept_set = {}
      kept.each { |id| kept_set[id] = true }
      roots = kept.select do |id|
        incoming[id].none? { |prevo| kept_set[prevo] }
      end
      roots = [kept.min_by { |id| order_index[id] }] if roots.empty?
      base = roots.min_by { |id| order_index[id] }
      ordered = []
      seen = {}
      queue = [base]
      until queue.empty?
        id = queue.shift
        next if seen[id] || !kept_set[id]
        seen[id] = true
        ordered << id
        kids = children[id].select { |child| kept_set[child] && !seen[child] }
        kids.sort_by! { |child| order_index[child] }
        queue.concat(kids)
      end
      kept.each do |id|
        next if seen[id]
        ordered << id
      end
      families << { base: base, members: ordered }
    end
    families.sort_by { |family| order_index[family[:base]] }
  end
end
