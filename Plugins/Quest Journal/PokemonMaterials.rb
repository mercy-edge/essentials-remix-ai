#===========================================================================
# Scarlet/Violet TM materials, plus materials invented for evolution families
# this game can battle that Scarlet/Violet never named.
# Official names follow Bulbapedia's TM Material list:
# https://bulbapedia.bulbagarden.net/wiki/TM_Material
# :base is the Paldea Pokédex, :teal_mask is Kitakami, :indigo_disk is Blueberry.
# :invented records are not from Scarlet/Violet. Species lists are the full
# PBS evolution family (see PokemonMaterialRules).
# No per-item icon except GIMMIGHOULCOIN; the rest use Graphics/Items/000.png.
#===========================================================================
module PokemonMaterials
  STANDARD_DESCRIPTION = "Material accidentally dropped by a Pokémon. It can be used to make TMs."
  GIMMIGHOUL_DESCRIPTION = "Material accidentally dropped by a Pokémon. It seems that Gimmighoul treasure and hoard these."

  # [id, name, origin, species, invented]
  RECORDS = [
    [:VENONATFANG, "Venonat Fang", :base, [:VENONAT, :VENOMOTH], false],
    [:DIGLETTDIRT, "Diglett Dirt", :base, [:DIGLETT, :DUGTRIO], false],
    [:MEOWTHFUR, "Meowth Fur", :base, [:MEOWTH, :PERSIAN, :PERRSERKER], false],
    [:PSYDUCKDOWN, "Psyduck Down", :base, [:PSYDUCK, :GOLDUCK], false],
    [:MANKEYFUR, "Mankey Fur", :base, [:MANKEY, :PRIMEAPE, :ANNIHILAPE], false],
    [:GROWLITHEFUR, "Growlithe Fur", :base, [:GROWLITHE, :ARCANINE], false],
    [:SLOWPOKECLAW, "Slowpoke Claw", :base, [:SLOWPOKE, :SLOWBRO, :SLOWKING], false],
    [:MAGNEMITESCREW, "Magnemite Screw", :base, [:MAGNEMITE, :MAGNETON, :MAGNEZONE], false],
    [:GRIMERTOXIN, "Grimer Toxin", :base, [:GRIMER, :MUK], false],
    [:SHELLDERPEARL, "Shellder Pearl", :base, [:SHELLDER, :CLOYSTER], false],
    [:GASTLYGAS, "Gastly Gas", :base, [:GASTLY, :HAUNTER, :GENGAR], false],
    [:DROWZEEFUR, "Drowzee Fur", :base, [:DROWZEE, :HYPNO], false],
    [:VOLTORBSPARKS, "Voltorb Sparks", :base, [:VOLTORB, :ELECTRODE], false],
    [:SCYTHERCLAW, "Scyther Claw", :base, [:SCYTHER, :SCIZOR, :KLEAVOR], false],
    [:TAUROSHAIR, "Tauros Hair", :base, [:TAUROS], false],
    [:MAGIKARPSCALES, "Magikarp Scales", :base, [:MAGIKARP, :GYARADOS], false],
    [:DITTOGOO, "Ditto Goo", :base, [:DITTO], false],
    [:EEVEEFUR, "Eevee Fur", :base, [:EEVEE, :VAPOREON, :JOLTEON, :FLAREON, :ESPEON, :UMBREON, :LEAFEON, :GLACEON, :SYLVEON], false],
    [:DRATINISCALES, "Dratini Scales", :base, [:DRATINI, :DRAGONAIR, :DRAGONITE], false],
    [:PICHUFUR, "Pichu Fur", :base, [:PICHU, :PIKACHU, :RAICHU], false],
    [:IGGLYBUFFFLUFF, "Igglybuff Fluff", :base, [:IGGLYBUFF, :JIGGLYPUFF, :WIGGLYTUFF], false],
    [:MAREEPWOOL, "Mareep Wool", :base, [:MAREEP, :FLAAFFY, :AMPHAROS], false],
    [:HOPPIPLEAF, "Hoppip Leaf", :base, [:HOPPIP, :SKIPLOOM, :JUMPLUFF], false],
    [:SUNKERNLEAF, "Sunkern Leaf", :base, [:SUNKERN, :SUNFLORA], false],
    [:WOOPERSLIME, "Wooper Slime", :base, [:WOOPER, :QUAGSIRE, :CLODSIRE], false],
    [:MURKROWBAUBLE, "Murkrow Bauble", :base, [:MURKROW, :HONCHKROW], false],
    [:MISDREAVUSTEARS, "Misdreavus Tears", :base, [:MISDREAVUS, :MISMAGIUS], false],
    [:GIRAFARIGFUR, "Girafarig Fur", :base, [:GIRAFARIG, :FARIGIRAF], false],
    [:PINECOHUSK, "Pineco Husk", :base, [:PINECO, :FORRETRESS], false],
    [:DUNSPARCESCALES, "Dunsparce Scales", :base, [:DUNSPARCE, :DUDUNSPARCE], false],
    [:QWILFISHSPINES, "Qwilfish Spines", :base, [:QWILFISH, :OVERQWIL], false],
    [:HERACROSSCLAW, "Heracross Claw", :base, [:HERACROSS], false],
    [:SNEASELCLAW, "Sneasel Claw", :base, [:SNEASEL, :WEAVILE, :SNEASLER], false],
    [:TEDDIURSACLAW, "Teddiursa Claw", :base, [:TEDDIURSA, :URSARING, :URSALUNA], false],
    [:DELIBIRDPARCEL, "Delibird Parcel", :base, [:DELIBIRD], false],
    [:HOUNDOURFANG, "Houndour Fang", :base, [:HOUNDOUR, :HOUNDOOM], false],
    [:PHANPYNAIL, "Phanpy Nail", :base, [:PHANPY, :DONPHAN], false],
    [:STANTLERHAIR, "Stantler Hair", :base, [:STANTLER, :WYRDEER], false],
    [:LARVITARCLAW, "Larvitar Claw", :base, [:LARVITAR, :PUPITAR, :TYRANITAR], false],
    [:WINGULLFEATHER, "Wingull Feather", :base, [:WINGULL, :PELIPPER], false],
    [:RALTSDUST, "Ralts Dust", :base, [:RALTS, :KIRLIA, :GARDEVOIR, :GALLADE], false],
    [:SURSKITSYRUP, "Surskit Syrup", :base, [:SURSKIT, :MASQUERAIN], false],
    [:SHROOMISHSPORES, "Shroomish Spores", :base, [:SHROOMISH, :BRELOOM], false],
    [:SLAKOTHFUR, "Slakoth Fur", :base, [:SLAKOTH, :VIGOROTH, :SLAKING], false],
    [:MAKUHITASWEAT, "Makuhita Sweat", :base, [:MAKUHITA, :HARIYAMA], false],
    [:AZURILLFUR, "Azurill Fur", :base, [:AZURILL, :MARILL, :AZUMARILL], false],
    [:SABLEYEGEM, "Sableye Gem", :base, [:SABLEYE], false],
    [:MEDITITESWEAT, "Meditite Sweat", :base, [:MEDITITE, :MEDICHAM], false],
    [:GULPINMUCUS, "Gulpin Mucus", :base, [:GULPIN, :SWALOT], false],
    [:NUMELLAVA, "Numel Lava", :base, [:NUMEL, :CAMERUPT], false],
    [:TORKOALCOAL, "Torkoal Coal", :base, [:TORKOAL], false],
    [:SPOINKPEARL, "Spoink Pearl", :base, [:SPOINK, :GRUMPIG], false],
    [:CACNEANEEDLE, "Cacnea Needle", :base, [:CACNEA, :CACTURNE], false],
    [:SWABLUFLUFF, "Swablu Fluff", :base, [:SWABLU, :ALTARIA], false],
    [:ZANGOOSECLAW, "Zangoose Claw", :base, [:ZANGOOSE], false],
    [:SEVIPERFANG, "Seviper Fang", :base, [:SEVIPER], false],
    [:BARBOACHSLIME, "Barboach Slime", :base, [:BARBOACH, :WHISCASH], false],
    [:SHUPPETSCRAP, "Shuppet Scrap", :base, [:SHUPPET, :BANETTE], false],
    [:TROPIUSLEAF, "Tropius Leaf", :base, [:TROPIUS], false],
    [:SNORUNTFUR, "Snorunt Fur", :base, [:SNORUNT, :GLALIE, :FROSLASS], false],
    [:LUVDISCSCALES, "Luvdisc Scales", :base, [:LUVDISC], false],
    [:BAGONSCALES, "Bagon Scales", :base, [:BAGON, :SHELGON, :SALAMENCE], false],
    [:STARLYFEATHER, "Starly Feather", :base, [:STARLY, :STARAVIA, :STARAPTOR], false],
    [:KRICKETOTSHELL, "Kricketot Shell", :base, [:KRICKETOT, :KRICKETUNE], false],
    [:SHINXFANG, "Shinx Fang", :base, [:SHINX, :LUXIO, :LUXRAY], false],
    [:COMBEEHONEY, "Combee Honey", :base, [:COMBEE, :VESPIQUEN], false],
    [:PACHIRISUFUR, "Pachirisu Fur", :base, [:PACHIRISU], false],
    [:BUIZELFUR, "Buizel Fur", :base, [:BUIZEL, :FLOATZEL], false],
    [:SHELLOSMUCUS, "Shellos Mucus", :base, [:SHELLOS, :GASTRODON], false],
    [:DRIFLOONGAS, "Drifloon Gas", :base, [:DRIFLOON, :DRIFBLIM], false],
    [:STUNKYFUR, "Stunky Fur", :base, [:STUNKY, :SKUNTANK], false],
    [:BRONZORFRAGMENT, "Bronzor Fragment", :base, [:BRONZOR, :BRONZONG], false],
    [:BONSLYTEARS, "Bonsly Tears", :base, [:BONSLY, :SUDOWOODO], false],
    [:HAPPINYDUST, "Happiny Dust", :base, [:HAPPINY, :CHANSEY, :BLISSEY], false],
    [:SPIRITOMBFRAGMENT, "Spiritomb Fragment", :base, [:SPIRITOMB], false],
    [:GIBLESCALES, "Gible Scales", :base, [:GIBLE, :GABITE, :GARCHOMP], false],
    [:RIOLUFUR, "Riolu Fur", :base, [:RIOLU, :LUCARIO], false],
    [:HIPPOPOTASSAND, "Hippopotas Sand", :base, [:HIPPOPOTAS, :HIPPOWDON], false],
    [:CROAGUNKPOISON, "Croagunk Poison", :base, [:CROAGUNK, :TOXICROAK], false],
    [:FINNEONSCALES, "Finneon Scales", :base, [:FINNEON, :LUMINEON], false],
    [:SNOVERBERRIES, "Snover Berries", :base, [:SNOVER, :ABOMASNOW], false],
    [:ROTOMSPARKS, "Rotom Sparks", :base, [:ROTOM], false],
    [:PETILILLEAF, "Petilil Leaf", :base, [:PETILIL, :LILLIGANT], false],
    [:BASCULINFANG, "Basculin Fang", :base, [:BASCULIN, :BASCULEGION], false],
    [:SANDILECLAW, "Sandile Claw", :base, [:SANDILE, :KROKOROK, :KROOKODILE], false],
    [:ZORUAFUR, "Zorua Fur", :base, [:ZORUA, :ZOROARK], false],
    [:GOTHITAEYELASH, "Gothita Eyelash", :base, [:GOTHITA, :GOTHORITA, :GOTHITELLE], false],
    [:DEERLINGHAIR, "Deerling Hair", :base, [:DEERLING, :SAWSBUCK], false],
    [:FOONGUSSPORES, "Foongus Spores", :base, [:FOONGUS, :AMOONGUSS], false],
    [:ALOMOMOLAMUCUS, "Alomomola Mucus", :base, [:ALOMOMOLA], false],
    [:TYNAMOSLIME, "Tynamo Slime", :base, [:TYNAMO, :EELEKTRIK, :EELEKTROSS], false],
    [:AXEWSCALES, "Axew Scales", :base, [:AXEW, :FRAXURE, :HAXORUS], false],
    [:CUBCHOOFUR, "Cubchoo Fur", :base, [:CUBCHOO, :BEARTIC], false],
    [:CRYOGONALICE, "Cryogonal Ice", :base, [:CRYOGONAL], false],
    [:PAWNIARDBLADE, "Pawniard Blade", :base, [:PAWNIARD, :BISHARP, :KINGAMBIT], false],
    [:RUFFLETFEATHER, "Rufflet Feather", :base, [:RUFFLET, :BRAVIARY], false],
    [:DEINOSCALES, "Deino Scales", :base, [:DEINO, :ZWEILOUS, :HYDREIGON], false],
    [:LARVESTAFUZZ, "Larvesta Fuzz", :base, [:LARVESTA, :VOLCARONA], false],
    [:FLETCHLINGFEATHER, "Fletchling Feather", :base, [:FLETCHLING, :FLETCHINDER, :TALONFLAME], false],
    [:SCATTERBUGPOWDER, "Scatterbug Powder", :base, [:SCATTERBUG, :SPEWPA, :VIVILLON], false],
    [:LITLEOTUFT, "Litleo Tuft", :base, [:LITLEO, :PYROAR], false],
    [:FLABEBEPOLLEN, "Flabébé Pollen", :base, [:FLABEBE, :FLOETTE, :FLORGES], false],
    [:SKIDDOLEAF, "Skiddo Leaf", :base, [:SKIDDO, :GOGOAT], false],
    [:SKRELPKELP, "Skrelp Kelp", :base, [:SKRELP, :DRAGALGE], false],
    [:CLAUNCHERCLAW, "Clauncher Claw", :base, [:CLAUNCHER, :CLAWITZER], false],
    [:HAWLUCHADOWN, "Hawlucha Down", :base, [:HAWLUCHA], false],
    [:DEDENNEFUR, "Dedenne Fur", :base, [:DEDENNE], false],
    [:GOOMYGOO, "Goomy Goo", :base, [:GOOMY, :SLIGGOO, :GOODRA], false],
    [:KLEFKIKEY, "Klefki Key", :base, [:KLEFKI], false],
    [:BERGMITEICE, "Bergmite Ice", :base, [:BERGMITE, :AVALUGG], false],
    [:NOIBATFUR, "Noibat Fur", :base, [:NOIBAT, :NOIVERN], false],
    [:YUNGOOSFUR, "Yungoos Fur", :base, [:YUNGOOS, :GUMSHOOS], false],
    [:CRABRAWLERSHELL, "Crabrawler Shell", :base, [:CRABRAWLER, :CRABOMINABLE], false],
    [:ORICORIOFEATHER, "Oricorio Feather", :base, [:ORICORIO], false],
    [:ROCKRUFFROCK, "Rockruff Rock", :base, [:ROCKRUFF, :LYCANROC], false],
    [:MAREANIESPIKE, "Mareanie Spike", :base, [:MAREANIE, :TOXAPEX], false],
    [:MUDBRAYMUD, "Mudbray Mud", :base, [:MUDBRAY, :MUDSDALE], false],
    [:FOMANTISLEAF, "Fomantis Leaf", :base, [:FOMANTIS, :LURANTIS], false],
    [:SALANDITGAS, "Salandit Gas", :base, [:SALANDIT, :SALAZZLE], false],
    [:BOUNSWEETSWEAT, "Bounsweet Sweat", :base, [:BOUNSWEET, :STEENEE, :TSAREENA], false],
    [:ORANGURUFUR, "Oranguru Fur", :base, [:ORANGURU], false],
    [:PASSIMIANFUR, "Passimian Fur", :base, [:PASSIMIAN], false],
    [:SANDYGASTSAND, "Sandygast Sand", :base, [:SANDYGAST, :PALOSSAND], false],
    [:KOMALACLAW, "Komala Claw", :base, [:KOMALA], false],
    [:MIMIKYUSCRAP, "Mimikyu Scrap", :base, [:MIMIKYU], false],
    [:BRUXISHTOOTH, "Bruxish Tooth", :base, [:BRUXISH], false],
    [:CHEWTLECLAW, "Chewtle Claw", :base, [:CHEWTLE, :DREDNAW], false],
    [:SKWOVETFUR, "Skwovet Fur", :base, [:SKWOVET, :GREEDENT], false],
    [:ARROKUDASCALES, "Arrokuda Scales", :base, [:ARROKUDA, :BARRASKEWDA], false],
    [:ROOKIDEEFEATHER, "Rookidee Feather", :base, [:ROOKIDEE, :CORVISQUIRE, :CORVIKNIGHT], false],
    [:TOXELSPARKS, "Toxel Sparks", :base, [:TOXEL, :TOXTRICITY], false],
    [:FALINKSSWEAT, "Falinks Sweat", :base, [:FALINKS], false],
    [:CUFANTTARNISH, "Cufant Tarnish", :base, [:CUFANT, :COPPERAJAH], false],
    [:ROLYCOLYCOAL, "Rolycoly Coal", :base, [:ROLYCOLY, :CARKOL, :COALOSSAL], false],
    [:SILICOBRASAND, "Silicobra Sand", :base, [:SILICOBRA, :SANDACONDA], false],
    [:INDEEDEEFUR, "Indeedee Fur", :base, [:INDEEDEE], false],
    [:PINCURCHINSPINES, "Pincurchin Spines", :base, [:PINCURCHIN], false],
    [:SNOMTHREAD, "Snom Thread", :base, [:SNOM, :FROSMOTH], false],
    [:IMPIDIMPHAIR, "Impidimp Hair", :base, [:IMPIDIMP, :MORGREM, :GRIMMSNARL], false],
    [:APPLINJUICE, "Applin Juice", :base, [:APPLIN, :FLAPPLE, :APPLETUN, :DIPPLIN, :HYDRAPPLE], false],
    [:SINISTEACHIP, "Sinistea Chip", :base, [:SINISTEA, :POLTEAGEIST], false],
    [:HATENNADUST, "Hatenna Dust", :base, [:HATENNA, :HATTREM, :HATTERENE], false],
    [:STONJOURNERSTONE, "Stonjourner Stone", :base, [:STONJOURNER], false],
    [:EISCUEDOWN, "Eiscue Down", :base, [:EISCUE], false],
    [:DREEPYPOWDER, "Dreepy Powder", :base, [:DREEPY, :DRAKLOAK, :DRAGAPULT], false],
    [:LECHONKHAIR, "Lechonk Hair", :base, [:LECHONK, :OINKOLOGNE], false],
    [:TAROUNTULATHREAD, "Tarountula Thread", :base, [:TAROUNTULA, :SPIDOPS], false],
    [:NYMBLECLAW, "Nymble Claw", :base, [:NYMBLE, :LOKIX], false],
    [:PAWMIFUR, "Pawmi Fur", :base, [:PAWMI, :PAWMO, :PAWMOT], false],
    [:TANDEMAUSFUR, "Tandemaus Fur", :base, [:TANDEMAUS, :MAUSHOLD], false],
    [:FIDOUGHFUR, "Fidough Fur", :base, [:FIDOUGH, :DACHSBUN], false],
    [:SMOLIVOIL, "Smoliv Oil", :base, [:SMOLIV, :DOLLIV, :ARBOLIVA], false],
    [:SQUAWKABILLYFEATHER, "Squawkabilly Feather", :base, [:SQUAWKABILLY], false],
    [:NACLISALT, "Nacli Salt", :base, [:NACLI, :NACLSTACK, :GARGANACL], false],
    [:CHARCADETSOOT, "Charcadet Soot", :base, [:CHARCADET, :ARMAROUGE, :CERULEDGE], false],
    [:TADBULBMUCUS, "Tadbulb Mucus", :base, [:TADBULB, :BELLIBOLT], false],
    [:WATTRELFEATHER, "Wattrel Feather", :base, [:WATTREL, :KILOWATTREL], false],
    [:MASCHIFFFANG, "Maschiff Fang", :base, [:MASCHIFF, :MABOSSTIFF], false],
    [:SHROODLEINK, "Shroodle Ink", :base, [:SHROODLE, :GRAFAIAI], false],
    [:BRAMBLINTWIG, "Bramblin Twig", :base, [:BRAMBLIN, :BRAMBLEGHAST], false],
    [:TOEDSCOOLFLAPS, "Toedscool Flaps", :base, [:TOEDSCOOL, :TOEDSCRUEL], false],
    [:KLAWFCLAW, "Klawf Claw", :base, [:KLAWF], false],
    [:CAPSAKIDSEED, "Capsakid Seed", :base, [:CAPSAKID, :SCOVILLAIN], false],
    [:RELLORMUD, "Rellor Mud", :base, [:RELLOR, :RABSCA], false],
    [:FLITTLEDOWN, "Flittle Down", :base, [:FLITTLE, :ESPATHRA], false],
    [:TINKATINKHAIR, "Tinkatink Hair", :base, [:TINKATINK, :TINKATUFF, :TINKATON], false],
    [:WIGLETTSAND, "Wiglett Sand", :base, [:WIGLETT, :WUGTRIO], false],
    [:BOMBIRDIERFEATHER, "Bombirdier Feather", :base, [:BOMBIRDIER], false],
    [:FINIZENMUCUS, "Finizen Mucus", :base, [:FINIZEN, :PALAFIN], false],
    [:VAROOMFUME, "Varoom Fume", :base, [:VAROOM, :REVAVROOM], false],
    [:CYCLIZARSCALES, "Cyclizar Scales", :base, [:CYCLIZAR], false],
    [:ORTHWORMTARNISH, "Orthworm Tarnish", :base, [:ORTHWORM], false],
    [:GLIMMETCRYSTAL, "Glimmet Crystal", :base, [:GLIMMET, :GLIMMORA], false],
    [:GREAVARDWAX, "Greavard Wax", :base, [:GREAVARD, :HOUNDSTONE], false],
    [:FLAMIGODOWN, "Flamigo Down", :base, [:FLAMIGO], false],
    [:CETODDLEGREASE, "Cetoddle Grease", :base, [:CETODDLE, :CETITAN], false],
    [:VELUZAFILLET, "Veluza Fillet", :base, [:VELUZA], false],
    [:DONDOZOWHISKER, "Dondozo Whisker", :base, [:DONDOZO], false],
    [:TATSUGIRISCALES, "Tatsugiri Scales", :base, [:TATSUGIRI], false],
    [:FRIGIBAXSCALES, "Frigibax Scales", :base, [:FRIGIBAX, :ARCTIBAX, :BAXCALIBUR], false],
    [:GIMMIGHOULCOIN, "Gimmighoul Coin", :base, [:GIMMIGHOUL, :GHOLDENGO], false],
    [:EKANSFANG, "Ekans Fang", :teal_mask, [:EKANS, :ARBOK], false],
    [:SANDSHREWCLAW, "Sandshrew Claw", :teal_mask, [:SANDSHREW, :SANDSLASH], false],
    [:VULPIXFUR, "Vulpix Fur", :teal_mask, [:VULPIX, :NINETALES], false],
    [:POLIWAGSLIME, "Poliwag Slime", :teal_mask, [:POLIWAG, :POLIWHIRL, :POLIWRATH, :POLITOED], false],
    [:BELLSPROUTVINE, "Bellsprout Vine", :teal_mask, [:BELLSPROUT, :WEEPINBELL, :VICTREEBEL], false],
    [:GEODUDEFRAGMENT, "Geodude Fragment", :teal_mask, [:GEODUDE, :GRAVELER, :GOLEM], false],
    [:KOFFINGGAS, "Koffing Gas", :teal_mask, [:KOFFING, :WEEZING], false],
    [:SENTRETFUR, "Sentret Fur", :teal_mask, [:SENTRET, :FURRET], false],
    [:HOOTHOOTFEATHER, "Hoothoot Feather", :teal_mask, [:HOOTHOOT, :NOCTOWL], false],
    [:SPINARAKTHREAD, "Spinarak Thread", :teal_mask, [:SPINARAK, :ARIADOS], false],
    [:CLEFFAFUR, "Cleffa Fur", :teal_mask, [:CLEFFA, :CLEFAIRY, :CLEFABLE], false],
    [:AIPOMHAIR, "Aipom Hair", :teal_mask, [:AIPOM, :AMBIPOM], false],
    [:YANMASPIKE, "Yanma Spike", :teal_mask, [:YANMA, :YANMEGA], false],
    [:GLIGARFANG, "Gligar Fang", :teal_mask, [:GLIGAR, :GLISCOR], false],
    [:SLUGMALAVA, "Slugma Lava", :teal_mask, [:SLUGMA, :MAGCARGO], false],
    [:SWINUBHAIR, "Swinub Hair", :teal_mask, [:SWINUB, :PILOSWINE, :MAMOSWINE], false],
    [:POOCHYENAFANG, "Poochyena Fang", :teal_mask, [:POOCHYENA, :MIGHTYENA], false],
    [:LOTADLEAF, "Lotad Leaf", :teal_mask, [:LOTAD, :LOMBRE, :LUDICOLO], false],
    [:SEEDOTSTEM, "Seedot Stem", :teal_mask, [:SEEDOT, :NUZLEAF, :SHIFTRY], false],
    [:NOSEPASSFRAGMENT, "Nosepass Fragment", :teal_mask, [:NOSEPASS, :PROBOPASS], false],
    [:VOLBEATFLUID, "Volbeat Fluid", :teal_mask, [:VOLBEAT], false],
    [:ILLUMISEFLUID, "Illumise Fluid", :teal_mask, [:ILLUMISE], false],
    [:CORPHISHSHELL, "Corphish Shell", :teal_mask, [:CORPHISH, :CRAWDAUNT], false],
    [:FEEBASSCALES, "Feebas Scales", :teal_mask, [:FEEBAS, :MILOTIC], false],
    [:DUSKULLFRAGMENT, "Duskull Fragment", :teal_mask, [:DUSKULL, :DUSCLOPS, :DUSKNOIR], false],
    [:CHINGLINGFRAGMENT, "Chingling Fragment", :teal_mask, [:CHINGLING, :CHIMECHO], false],
    [:MUNCHLAXFANG, "Munchlax Fang", :teal_mask, [:MUNCHLAX, :SNORLAX], false],
    [:TIMBURRSWEAT, "Timburr Sweat", :teal_mask, [:TIMBURR, :GURDURR, :CONKELDURR], false],
    [:SEWADDLELEAF, "Sewaddle Leaf", :teal_mask, [:SEWADDLE, :SWADLOON, :LEAVANNY], false],
    [:DUCKLETTFEATHER, "Ducklett Feather", :teal_mask, [:DUCKLETT, :SWANNA], false],
    [:LITWICKSOOT, "Litwick Soot", :teal_mask, [:LITWICK, :LAMPENT, :CHANDELURE], false],
    [:MIENFOOCLAW, "Mienfoo Claw", :teal_mask, [:MIENFOO, :MIENSHAO], false],
    [:VULLABYFEATHER, "Vullaby Feather", :teal_mask, [:VULLABY, :MANDIBUZZ], false],
    [:CARBINKJEWEL, "Carbink Jewel", :teal_mask, [:CARBINK], false],
    [:PHANTUMPTWIG, "Phantump Twig", :teal_mask, [:PHANTUMP, :TREVENANT], false],
    [:GRUBBINTHREAD, "Grubbin Thread", :teal_mask, [:GRUBBIN, :CHARJABUG, :VIKAVOLT], false],
    [:CUTIEFLYPOWDER, "Cutiefly Powder", :teal_mask, [:CUTIEFLY, :RIBOMBEE], false],
    [:JANGMOOSCALES, "Jangmo-o Scales", :teal_mask, [:JANGMOO, :HAKAMOO, :KOMMOO], false],
    [:CRAMORANTDOWN, "Cramorant Down", :teal_mask, [:CRAMORANT], false],
    [:MORPEKOSNACK, "Morpeko Snack", :teal_mask, [:MORPEKO], false],
    [:POLTCHAGEISTPOWDER, "Poltchageist Powder", :teal_mask, [:POLTCHAGEIST, :SINISTCHA], false],
    [:ODDISHLEAF, "Oddish Leaf", :indigo_disk, [:ODDISH, :GLOOM, :VILEPLUME, :BELLOSSOM], false],
    [:TENTACOOLSTINGER, "Tentacool Stinger", :indigo_disk, [:TENTACOOL, :TENTACRUEL], false],
    [:DODUODOWN, "Doduo Down", :indigo_disk, [:DODUO, :DODRIO], false],
    [:SEELFUR, "Seel Fur", :indigo_disk, [:SEEL, :DEWGONG], false],
    [:EXEGGCUTESHELL, "Exeggcute Shell", :indigo_disk, [:EXEGGCUTE, :EXEGGUTOR], false],
    [:RHYHORNFANG, "Rhyhorn Fang", :indigo_disk, [:RHYHORN, :RHYDON, :RHYPERIOR], false],
    [:HORSEAINK, "Horsea Ink", :indigo_disk, [:HORSEA, :SEADRA, :KINGDRA], false],
    [:LAPRASTEARDROP, "Lapras Teardrop", :indigo_disk, [:LAPRAS], false],
    [:PORYGONFRAGMENT, "Porygon Fragment", :indigo_disk, [:PORYGON, :PORYGON2, :PORYGONZ], false],
    [:CHINCHOUSPARKS, "Chinchou Sparks", :indigo_disk, [:CHINCHOU, :LANTURN], false],
    [:SNUBBULLHAIR, "Snubbull Hair", :indigo_disk, [:SNUBBULL, :GRANBULL], false],
    [:SKARMORYFEATHER, "Skarmory Feather", :indigo_disk, [:SKARMORY], false],
    [:SMEARGLEPAINT, "Smeargle Paint", :indigo_disk, [:SMEARGLE], false],
    [:TYROGUESWEAT, "Tyrogue Sweat", :indigo_disk, [:TYROGUE, :HITMONLEE, :HITMONCHAN, :HITMONTOP], false],
    [:ELEKIDFUR, "Elekid Fur", :indigo_disk, [:ELEKID, :ELECTABUZZ, :ELECTIVIRE], false],
    [:MAGBYHAIR, "Magby Hair", :indigo_disk, [:MAGBY, :MAGMAR, :MAGMORTAR], false],
    [:PLUSLEFUR, "Plusle Fur", :indigo_disk, [:PLUSLE], false],
    [:MINUNFUR, "Minun Fur", :indigo_disk, [:MINUN], false],
    [:TRAPINCHSHELL, "Trapinch Shell", :indigo_disk, [:TRAPINCH, :VIBRAVA, :FLYGON], false],
    [:BELDUMCLAW, "Beldum Claw", :indigo_disk, [:BELDUM, :METANG, :METAGROSS], false],
    [:CRANIDOSSPIKE, "Cranidos Spike", :indigo_disk, [:CRANIDOS, :RAMPARDOS], false],
    [:SHIELDONCLAW, "Shieldon Claw", :indigo_disk, [:SHIELDON, :BASTIODON], false],
    [:BLITZLEMANEHAIR, "Blitzle Mane Hair", :indigo_disk, [:BLITZLE, :ZEBSTRIKA], false],
    [:DRILBURCLAW, "Drilbur Claw", :indigo_disk, [:DRILBUR, :EXCADRILL], false],
    [:COTTONEEFLUFF, "Cottonee Fluff", :indigo_disk, [:COTTONEE, :WHIMSICOTT], false],
    [:SCRAGGYSWEAT, "Scraggy Sweat", :indigo_disk, [:SCRAGGY, :SCRAFTY], false],
    [:MINCCINOFUR, "Minccino Fur", :indigo_disk, [:MINCCINO, :CINCCINO], false],
    [:SOLOSISGEL, "Solosis Gel", :indigo_disk, [:SOLOSIS, :DUOSION, :REUNICLUS], false],
    [:JOLTIKTHREAD, "Joltik Thread", :indigo_disk, [:JOLTIK, :GALVANTULA], false],
    [:GOLETTSHARD, "Golett Shard", :indigo_disk, [:GOLETT, :GOLURK], false],
    [:ESPURRFUR, "Espurr Fur", :indigo_disk, [:ESPURR, :MEOWSTIC], false],
    [:INKAYINK, "Inkay Ink", :indigo_disk, [:INKAY, :MALAMAR], false],
    [:PIKIPEKFEATHER, "Pikipek Feather", :indigo_disk, [:PIKIPEK, :TRUMBEAK, :TOUCANNON], false],
    [:DEWPIDERTHREAD, "Dewpider Thread", :indigo_disk, [:DEWPIDER, :ARAQUANID], false],
    [:COMFEYFLOWER, "Comfey Flower", :indigo_disk, [:COMFEY], false],
    [:MINIORSHELL, "Minior Shell", :indigo_disk, [:MINIOR], false],
    [:MILCERYCREAM, "Milcery Cream", :indigo_disk, [:MILCERY, :ALCREMIE], false],
    [:DURALUDONTARNISH, "Duraludon Tarnish", :indigo_disk, [:DURALUDON, :ARCHALUDON], false],
    # Invented for this project, not from Scarlet/Violet.
    [:BULBASAURLEAF, "Bulbasaur Leaf", :invented, [:BULBASAUR, :IVYSAUR, :VENUSAUR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHARMANDERSOOT, "Charmander Soot", :invented, [:CHARMANDER, :CHARMELEON, :CHARIZARD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SQUIRTLESHELL, "Squirtle Shell", :invented, [:SQUIRTLE, :WARTORTLE, :BLASTOISE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CATERPIETHREAD, "Caterpie Thread", :invented, [:CATERPIE, :METAPOD, :BUTTERFREE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WEEDLETHREAD, "Weedle Thread", :invented, [:WEEDLE, :KAKUNA, :BEEDRILL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PIDGEYFEATHER, "Pidgey Feather", :invented, [:PIDGEY, :PIDGEOTTO, :PIDGEOT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:RATTATAWHISKER, "Rattata Whisker", :invented, [:RATTATA, :RATICATE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SPEAROWFEATHER, "Spearow Feather", :invented, [:SPEAROW, :FEAROW], true],
    # Invented for this project, not from Scarlet/Violet.
    [:NIDORANFTOXIN, "Nidoran♀ Toxin", :invented, [:NIDORANfE, :NIDORINA, :NIDOQUEEN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:NIDORANMTOXIN, "Nidoran♂ Toxin", :invented, [:NIDORANmA, :NIDORINO, :NIDOKING], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ZUBATFANG, "Zubat Fang", :invented, [:ZUBAT, :GOLBAT, :CROBAT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PARASSPORES, "Paras Spores", :invented, [:PARAS, :PARASECT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ABRATEARS, "Abra Tears", :invented, [:ABRA, :KADABRA, :ALAKAZAM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MACHOPSWEAT, "Machop Sweat", :invented, [:MACHOP, :MACHOKE, :MACHAMP], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PONYTAFUR, "Ponyta Fur", :invented, [:PONYTA, :RAPIDASH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FARFETCHDFEATHER, "Farfetch'd Feather", :invented, [:FARFETCHD, :SIRFETCHD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ONIXDUST, "Onix Dust", :invented, [:ONIX, :STEELIX], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KRABBYCLAW, "Krabby Claw", :invented, [:KRABBY, :KINGLER], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CUBONEDUST, "Cubone Dust", :invented, [:CUBONE, :MAROWAK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LICKITUNGFUR, "Lickitung Fur", :invented, [:LICKITUNG, :LICKILICKY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TANGELALEAF, "Tangela Leaf", :invented, [:TANGELA, :TANGROWTH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KANGASKHANFUR, "Kangaskhan Fur", :invented, [:KANGASKHAN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:GOLDEENSCALES, "Goldeen Scales", :invented, [:GOLDEEN, :SEAKING], true],
    # Invented for this project, not from Scarlet/Violet.
    [:STARYUSCALES, "Staryu Scales", :invented, [:STARYU, :STARMIE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PINSIRCLAW, "Pinsir Claw", :invented, [:PINSIR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:OMANYTESCALES, "Omanyte Scales", :invented, [:OMANYTE, :OMASTAR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KABUTOSHELL, "Kabuto Shell", :invented, [:KABUTO, :KABUTOPS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:AERODACTYLFEATHER, "Aerodactyl Feather", :invented, [:AERODACTYL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHIKORITALEAF, "Chikorita Leaf", :invented, [:CHIKORITA, :BAYLEEF, :MEGANIUM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CYNDAQUILWHISKER, "Cyndaquil Whisker", :invented, [:CYNDAQUIL, :QUILAVA, :TYPHLOSION], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TOTODILESCALES, "Totodile Scales", :invented, [:TOTODILE, :CROCONAW, :FERALIGATR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LEDYBAFEATHER, "Ledyba Feather", :invented, [:LEDYBA, :LEDIAN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TOGEPISHELL, "Togepi Shell", :invented, [:TOGEPI, :TOGETIC, :TOGEKISS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:NATUFEATHER, "Natu Feather", :invented, [:NATU, :XATU], true],
    # Invented for this project, not from Scarlet/Violet.
    [:UNOWNGLYPH, "Unown Glyph", :invented, [:UNOWN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SHUCKLETHREAD, "Shuckle Thread", :invented, [:SHUCKLE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CORSOLASCALES, "Corsola Scales", :invented, [:CORSOLA, :CURSOLA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:REMORAIDSCALES, "Remoraid Scales", :invented, [:REMORAID, :OCTILLERY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SMOOCHUMCRYSTAL, "Smoochum Crystal", :invented, [:SMOOCHUM, :JYNX], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MILTANKFUR, "Miltank Fur", :invented, [:MILTANK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TREECKOLEAF, "Treecko Leaf", :invented, [:TREECKO, :GROVYLE, :SCEPTILE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TORCHICFEATHER, "Torchic Feather", :invented, [:TORCHIC, :COMBUSKEN, :BLAZIKEN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MUDKIPSCALES, "Mudkip Scales", :invented, [:MUDKIP, :MARSHTOMP, :SWAMPERT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ZIGZAGOONFUR, "Zigzagoon Fur", :invented, [:ZIGZAGOON, :LINOONE, :OBSTAGOON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WURMPLETHREAD, "Wurmple Thread", :invented, [:WURMPLE, :SILCOON, :CASCOON, :BEAUTIFLY, :DUSTOX], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TAILLOWFEATHER, "Taillow Feather", :invented, [:TAILLOW, :SWELLOW], true],
    # Invented for this project, not from Scarlet/Violet.
    [:NINCADATHREAD, "Nincada Thread", :invented, [:NINCADA, :NINJASK, :SHEDINJA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WHISMURFUR, "Whismur Fur", :invented, [:WHISMUR, :LOUDRED, :EXPLOUD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SKITTYFUR, "Skitty Fur", :invented, [:SKITTY, :DELCATTY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MAWILESHARD, "Mawile Shard", :invented, [:MAWILE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ARONDUST, "Aron Dust", :invented, [:ARON, :LAIRON, :AGGRON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ELECTRIKESPARKS, "Electrike Sparks", :invented, [:ELECTRIKE, :MANECTRIC], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CARVANHASCALES, "Carvanha Scales", :invented, [:CARVANHA, :SHARPEDO], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WAILMERSCALES, "Wailmer Scales", :invented, [:WAILMER, :WAILORD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SPINDAFUR, "Spinda Fur", :invented, [:SPINDA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LUNATONEDUST, "Lunatone Dust", :invented, [:LUNATONE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SOLROCKDUST, "Solrock Dust", :invented, [:SOLROCK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BALTOYDUST, "Baltoy Dust", :invented, [:BALTOY, :CLAYDOL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LILEEPLEAF, "Lileep Leaf", :invented, [:LILEEP, :CRADILY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ANORITHTHREAD, "Anorith Thread", :invented, [:ANORITH, :ARMALDO], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CASTFORMFUR, "Castform Fur", :invented, [:CASTFORM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KECLEONFUR, "Kecleon Fur", :invented, [:KECLEON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ABSOLFANG, "Absol Fang", :invented, [:ABSOL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WYNAUTTEARS, "Wynaut Tears", :invented, [:WYNAUT, :WOBBUFFET], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SPHEALSCALES, "Spheal Scales", :invented, [:SPHEAL, :SEALEO, :WALREIN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CLAMPERLSHELL, "Clamperl Shell", :invented, [:CLAMPERL, :HUNTAIL, :GOREBYSS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:RELICANTHSCALES, "Relicanth Scales", :invented, [:RELICANTH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TURTWIGLEAF, "Turtwig Leaf", :invented, [:TURTWIG, :GROTLE, :TORTERRA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHIMCHARSOOT, "Chimchar Soot", :invented, [:CHIMCHAR, :MONFERNO, :INFERNAPE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PIPLUPSCALES, "Piplup Scales", :invented, [:PIPLUP, :PRINPLUP, :EMPOLEON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BIDOOFWHISKER, "Bidoof Whisker", :invented, [:BIDOOF, :BIBAREL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BUDEWLEAF, "Budew Leaf", :invented, [:BUDEW, :ROSELIA, :ROSERADE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BURMYTHREAD, "Burmy Thread", :invented, [:BURMY, :WORMADAM, :MOTHIM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHERUBILEAF, "Cherubi Leaf", :invented, [:CHERUBI, :CHERRIM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BUNEARYWHISKER, "Buneary Whisker", :invented, [:BUNEARY, :LOPUNNY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:GLAMEOWFUR, "Glameow Fur", :invented, [:GLAMEOW, :PURUGLY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MIMEJRTEARS, "Mime Jr. Tears", :invented, [:MIMEJR, :MRMIME, :MRRIME], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHATOTFEATHER, "Chatot Feather", :invented, [:CHATOT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SKORUPICLAW, "Skorupi Claw", :invented, [:SKORUPI, :DRAPION], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CARNIVINETHREAD, "Carnivine Thread", :invented, [:CARNIVINE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MANTYKESCALES, "Mantyke Scales", :invented, [:MANTYKE, :MANTINE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SNIVYLEAF, "Snivy Leaf", :invented, [:SNIVY, :SERVINE, :SERPERIOR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TEPIGFUR, "Tepig Fur", :invented, [:TEPIG, :PIGNITE, :EMBOAR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:OSHAWOTTSCALES, "Oshawott Scales", :invented, [:OSHAWOTT, :DEWOTT, :SAMUROTT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PATRATFUR, "Patrat Fur", :invented, [:PATRAT, :WATCHOG], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LILLIPUPFUR, "Lillipup Fur", :invented, [:LILLIPUP, :HERDIER, :STOUTLAND], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PURRLOINFANG, "Purrloin Fang", :invented, [:PURRLOIN, :LIEPARD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PANSAGELEAF, "Pansage Leaf", :invented, [:PANSAGE, :SIMISAGE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PANSEARSOOT, "Pansear Soot", :invented, [:PANSEAR, :SIMISEAR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PANPOURSCALES, "Panpour Scales", :invented, [:PANPOUR, :SIMIPOUR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MUNNATEARS, "Munna Tears", :invented, [:MUNNA, :MUSHARNA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PIDOVEFEATHER, "Pidove Feather", :invented, [:PIDOVE, :TRANQUILL, :UNFEZANT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ROGGENROLADUST, "Roggenrola Dust", :invented, [:ROGGENROLA, :BOLDORE, :GIGALITH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WOOBATFANG, "Woobat Fang", :invented, [:WOOBAT, :SWOOBAT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:AUDINOFUR, "Audino Fur", :invented, [:AUDINO], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TYMPOLESCALES, "Tympole Scales", :invented, [:TYMPOLE, :PALPITOAD, :SEISMITOAD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:THROHSWEAT, "Throh Sweat", :invented, [:THROH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SAWKSWEAT, "Sawk Sweat", :invented, [:SAWK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:VENIPEDETOXIN, "Venipede Toxin", :invented, [:VENIPEDE, :WHIRLIPEDE, :SCOLIPEDE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DARUMAKASOOT, "Darumaka Soot", :invented, [:DARUMAKA, :DARMANITAN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MARACTUSLEAF, "Maractus Leaf", :invented, [:MARACTUS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DWEBBLEDUST, "Dwebble Dust", :invented, [:DWEBBLE, :CRUSTLE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SIGILYPHFEATHER, "Sigilyph Feather", :invented, [:SIGILYPH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:YAMASKGAS, "Yamask Gas", :invented, [:YAMASK, :COFAGRIGUS, :RUNERIGUS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TIRTOUGASHELL, "Tirtouga Shell", :invented, [:TIRTOUGA, :CARRACOSTA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ARCHENFEATHER, "Archen Feather", :invented, [:ARCHEN, :ARCHEOPS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TRUBBISHTOXIN, "Trubbish Toxin", :invented, [:TRUBBISH, :GARBODOR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:VANILLITECRYSTAL, "Vanillite Crystal", :invented, [:VANILLITE, :VANILLISH, :VANILLUXE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:EMOLGAWHISKER, "Emolga Whisker", :invented, [:EMOLGA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KARRABLASTSHELL, "Karrablast Shell", :invented, [:KARRABLAST, :ESCAVALIER], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FRILLISHSCALES, "Frillish Scales", :invented, [:FRILLISH, :JELLICENT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FERROSEEDLEAF, "Ferroseed Leaf", :invented, [:FERROSEED, :FERROTHORN], true],
    # Invented for this project, not from Scarlet/Violet.
    [:KLINKSHARD, "Klink Shard", :invented, [:KLINK, :KLANG, :KLINKLANG], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ELGYEMTEARS, "Elgyem Tears", :invented, [:ELGYEM, :BEHEEYEM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SHELMETTHREAD, "Shelmet Thread", :invented, [:SHELMET, :ACCELGOR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:STUNFISKSPARKS, "Stunfisk Sparks", :invented, [:STUNFISK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DRUDDIGONSCALES, "Druddigon Scales", :invented, [:DRUDDIGON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BOUFFALANTFUR, "Bouffalant Fur", :invented, [:BOUFFALANT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:HEATMORSOOT, "Heatmor Soot", :invented, [:HEATMOR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DURANTCLAW, "Durant Claw", :invented, [:DURANT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CHESPINLEAF, "Chespin Leaf", :invented, [:CHESPIN, :QUILLADIN, :CHESNAUGHT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FENNEKINFUR, "Fennekin Fur", :invented, [:FENNEKIN, :BRAIXEN, :DELPHOX], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FROAKIESCALES, "Froakie Scales", :invented, [:FROAKIE, :FROGADIER, :GRENINJA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BUNNELBYFUR, "Bunnelby Fur", :invented, [:BUNNELBY, :DIGGERSBY], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PANCHAMSWEAT, "Pancham Sweat", :invented, [:PANCHAM, :PANGORO], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FURFROUFUR, "Furfrou Fur", :invented, [:FURFROU], true],
    # Invented for this project, not from Scarlet/Violet.
    [:HONEDGEGAS, "Honedge Gas", :invented, [:HONEDGE, :DOUBLADE, :AEGISLASH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SPRITZEEPOWDER, "Spritzee Powder", :invented, [:SPRITZEE, :AROMATISSE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SWIRLIXPOWDER, "Swirlix Powder", :invented, [:SWIRLIX, :SLURPUFF], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BINACLESCALES, "Binacle Scales", :invented, [:BINACLE, :BARBARACLE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:HELIOPTILESPARKS, "Helioptile Sparks", :invented, [:HELIOPTILE, :HELIOLISK], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TYRUNTSCALES, "Tyrunt Scales", :invented, [:TYRUNT, :TYRANTRUM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:AMAURADUST, "Amaura Dust", :invented, [:AMAURA, :AURORUS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PUMPKABOOLEAF, "Pumpkaboo Leaf", :invented, [:PUMPKABOO, :GOURGEIST], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ROWLETLEAF, "Rowlet Leaf", :invented, [:ROWLET, :DARTRIX, :DECIDUEYE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:LITTENFUR, "Litten Fur", :invented, [:LITTEN, :TORRACAT, :INCINEROAR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:POPPLIOFUR, "Popplio Fur", :invented, [:POPPLIO, :BRIONNE, :PRIMARINA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WISHIWASHISCALES, "Wishiwashi Scales", :invented, [:WISHIWASHI], true],
    # Invented for this project, not from Scarlet/Violet.
    [:MORELULLLEAF, "Morelull Leaf", :invented, [:MORELULL, :SHIINOTIC], true],
    # Invented for this project, not from Scarlet/Violet.
    [:STUFFULSWEAT, "Stufful Sweat", :invented, [:STUFFUL, :BEWEAR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WIMPODSCALES, "Wimpod Scales", :invented, [:WIMPOD, :GOLISOPOD], true],
    # Invented for this project, not from Scarlet/Violet.
    [:PYUKUMUKUSCALES, "Pyukumuku Scales", :invented, [:PYUKUMUKU], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TURTONATORSHELL, "Turtonator Shell", :invented, [:TURTONATOR], true],
    # Invented for this project, not from Scarlet/Violet.
    [:TOGEDEMARUSPARKS, "Togedemaru Sparks", :invented, [:TOGEDEMARU], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DRAMPASCALES, "Drampa Scales", :invented, [:DRAMPA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DHELMISELEAF, "Dhelmise Leaf", :invented, [:DHELMISE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:GROOKEYLEAF, "Grookey Leaf", :invented, [:GROOKEY, :THWACKEY, :RILLABOOM], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SCORBUNNYWHISKER, "Scorbunny Whisker", :invented, [:SCORBUNNY, :RABOOT, :CINDERACE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SOBBLESCALES, "Sobble Scales", :invented, [:SOBBLE, :DRIZZILE, :INTELEON], true],
    # Invented for this project, not from Scarlet/Violet.
    [:BLIPBUGTHREAD, "Blipbug Thread", :invented, [:BLIPBUG, :DOTTLER, :ORBEETLE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:NICKITFUR, "Nickit Fur", :invented, [:NICKIT, :THIEVUL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:GOSSIFLEURLEAF, "Gossifleur Leaf", :invented, [:GOSSIFLEUR, :ELDEGOSS], true],
    # Invented for this project, not from Scarlet/Violet.
    [:WOOLOOFUR, "Wooloo Fur", :invented, [:WOOLOO, :DUBWOOL], true],
    # Invented for this project, not from Scarlet/Violet.
    [:YAMPERFUR, "Yamper Fur", :invented, [:YAMPER, :BOLTUND], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SIZZLIPEDESOOT, "Sizzlipede Soot", :invented, [:SIZZLIPEDE, :CENTISKORCH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:CLOBBOPUSSWEAT, "Clobbopus Sweat", :invented, [:CLOBBOPUS, :GRAPPLOCT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DRACOZOLTSCALES, "Dracozolt Scales", :invented, [:DRACOZOLT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ARCTOZOLTSPARKS, "Arctozolt Sparks", :invented, [:ARCTOZOLT], true],
    # Invented for this project, not from Scarlet/Violet.
    [:DRACOVISHSHELL, "Dracovish Shell", :invented, [:DRACOVISH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:ARCTOVISHSHELL, "Arctovish Shell", :invented, [:ARCTOVISH], true],
    # Invented for this project, not from Scarlet/Violet.
    [:SPRIGATITOLEAF, "Sprigatito Leaf", :invented, [:SPRIGATITO, :FLORAGATO, :MEOWSCARADA], true],
    # Invented for this project, not from Scarlet/Violet.
    [:FUECOCOSOOT, "Fuecoco Soot", :invented, [:FUECOCO, :CROCALOR, :SKELEDIRGE], true],
    # Invented for this project, not from Scarlet/Violet.
    [:QUAXLYFEATHER, "Quaxly Feather", :invented, [:QUAXLY, :QUAXWELL, :QUAQUAVAL], true],
  ].freeze

  # Bulbapedia source species with no matching species id in this project.
  OMITTED_SPECIES = {
    # none
  }.freeze

  BY_ITEM = {}
  BY_SPECIES = {}
  RECORDS.each do |item_id, name, origin, species, invented|
    invented = false if invented.nil?
    BY_ITEM[item_id] = { name: name, origin: origin, species: species, invented: invented }
    species.each do |sp|
      BY_SPECIES[sp] ||= []
      BY_SPECIES[sp].push(item_id) unless BY_SPECIES[sp].include?(item_id)
    end
  end
  BY_ITEM.freeze
  BY_SPECIES.each_value(&:freeze)
  BY_SPECIES.freeze

  def self.items_for_species(species)
    return [] if species.nil?
    BY_SPECIES[species.to_sym] || []
  end

  def self.description_for(item_id)
    return GIMMIGHOUL_DESCRIPTION if item_id.to_sym == :GIMMIGHOULCOIN
    STANDARD_DESCRIPTION
  end
end
