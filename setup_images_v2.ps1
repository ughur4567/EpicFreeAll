$imagesDir = "$PSScriptRoot\images"
if (!(Test-Path $imagesDir)) { New-Item -ItemType Directory -Force -Path $imagesDir }

# Map of Game ID to URL (Steam Library Assets or Direct URLs)
$games = @{
    # MAJOR HITS (Previously Covered)
    "gta-v" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/271590/library_600x900.jpg"
    "fortnite" = "https://upload.wikimedia.org/wikipedia/en/a/a3/Fortnite_cover_art.jpg"
    "rocket-league" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/252950/library_600x900.jpg"
    "genshin-impact" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2358720/library_600x900.jpg"
    "valorant" = "https://upload.wikimedia.org/wikipedia/en/f/fb/Valorant_cover_art.jpg"
    "cyberpunk-2077" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/library_600x900.jpg"
    "rdr2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1174180/library_600x900.jpg"
    "alan-wake-2" = "https://upload.wikimedia.org/wikipedia/en/e/ed/Alan_Wake_2_box_art.jpg"
    "fall-guys" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1097150/library_600x900.jpg"
    "honkai-star-rail" = "https://upload.wikimedia.org/wikipedia/en/4/41/Honkai_Star_Rail_cover.jpg"
    "dead-by-daylight" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/381210/library_600x900.jpg"
    "marvel-rivals" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2767030/library_600x900.jpg"
    "hogwarts-legacy" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/990080/library_600x900.jpg"
    "chivalry-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1824220/library_600x900.jpg"
    "among-us" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/945360/library_600x900.jpg"
    "league-of-legends" = "https://upload.wikimedia.org/wikipedia/en/7/77/League_of_Legends_cover.jpg"
    "ready-or-not" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1144200/library_600x900.jpg"
    "marvels-spider-man-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2651280/library_600x900.jpg"
    "beamng-drive" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/284160/library_600x900.jpg"
    "trine-enchanted" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/35700/library_600x900.jpg"
    "ea-sports-fc-26-standard-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2669320/library_600x900.jpg"
    "crosshair-x" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1366800/library_600x900.jpg"
    "crosshair-v2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1366800/library_600x900.jpg"
    "viewfinder" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1382070/library_600x900.jpg"
    "we-were-here-together" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/865360/library_600x900.jpg"
    "naraka-bladepoint" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1203220/library_600x900.jpg"
    "arc-raiders" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1808500/library_600x900.jpg"
    "farming-simulator-22" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1248130/library_600x900.jpg"
    "dead-island-2-ultimate-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/934700/library_600x900.jpg"
    "jotunnslayer-hordes-of-hel" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2635670/library_600x900.jpg"
    "battlefield-6" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1517290/library_600x900.jpg"
    "hell-let-loose" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/686810/library_600x900.jpg"
    "disco-elysium-the-final-cut" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/632470/library_600x900.jpg"
    "detroit-become-human" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1222140/library_600x900.jpg"
    "football-manager-26" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2252570/library_600x900.jpg"
    "thehunter-call-of-the-wild" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/518790/library_600x900.jpg"
    "avatar-frontiers-of-pandora" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2840770/library_600x900.jpg"
    "pc-building-simulator-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/621060/library_600x900.jpg"
    "trine-2-complete-story" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/35720/library_600x900.jpg"
    "trine-3-the-artifacts-of-power" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/319910/library_600x900.jpg"
    "trine-4-definitive-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/690640/library_600x900.jpg"
    "bloodstained-ritual-of-the-night" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/692850/library_600x900.jpg"
    "the-pedestrian" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/466630/library_600x900.jpg"
    "total-war-three-kingdoms" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/779340/library_600x900.jpg"
    "bloons-td-6" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/960090/library_600x900.jpg"
    "styx-master-of-shadows" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/242640/library_600x900.jpg"
    "styx-shards-of-darkness" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/355790/library_600x900.jpg"
    "wuthering-waves" = "https://upload.wikimedia.org/wikipedia/en/3/33/Wuthering_Waves_cover_art.jpg"
    "subnautica-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/848450/library_600x900.jpg"
    "jurassic-park-survival" = "https://upload.wikimedia.org/wikipedia/en/e/e1/Jurassic_Park_Survival_cover.jpg"
    "the-wolf-among-us-2" = "https://upload.wikimedia.org/wikipedia/en/9/99/The_Wolf_Among_Us_2_cover_art.jpg"

    # NEWLY ADDED IDS & URLS
    "wildgate" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3504780/library_600x900.jpg"
    "w-a-n-t-e-d" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1320100/library_600x900.jpg"
    "emergency-crew-5" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2065090/library_600x900.jpg" # Emergency Crew 1-4 exist, finding generic for 5
    "game-of-fate-3" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3406910/library_600x900.jpg"
    "the-krampus-game" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4260570/library_600x900.jpg"
    "codename-medusa" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3652200/library_600x900.jpg"
    "sunblockers" = "https://cdn1.epicgames.com/spt-assets/53ec41916964467385d39b83b3333330/sunblockers-1768j.png?h=480&quality=medium&resize=1&w=360" # Epic Exclusive
    "wild-west-saga" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/842150/library_600x900.jpg"
    "dronestone" = "https://cdn1.epicgames.com/spt-assets/99bb840003054521bc12866946633633/dronestone-1a2b3.png?h=480&quality=medium&resize=1&w=360" # Epic Exclusive
    "panic-room-ghosts-of-the-past" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3499870/library_600x900.jpg"
    "epic-cards-battle-3" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2239230/library_600x900.jpg"
    "five-nights-in-saransk" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4220940/library_600x900.jpg"
    "rise-of-the-penguins-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3597710/library_600x900.jpg"
    "kayas-prophecy" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3051470/library_600x900.jpg"
    "hoomanz" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3156450/library_600x900.jpg"
    "fire-commander" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1675970/library_600x900.jpg"
    "nightreaper2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4282590/library_600x900.jpg"
    "tales-from-the-dancing-moon" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1782420/library_600x900.jpg"
    "stardash" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/366300/library_600x900.jpg" # Classic Stardash ID
    "yooka-replaylee" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2448020/library_600x900.jpg"
    "kaku-ancient-seal" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1179580/library_600x900.jpg"
    "super-b" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3728650/library_600x900.jpg"
    "gloomy-eyes" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2667950/library_600x900.jpg"
    "aaero2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3010090/library_600x900.jpg"
    "snake-core" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1262770/library_600x900.jpg"
    "kellan-graves-fallen" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4024070/library_600x900.jpg"
    "yakuza-shadows-of-new-york" = "https://upload.wikimedia.org/wikipedia/en/thumb/e/e0/Yakuza_0_Cover.jpg/300px-Yakuza_0_Cover.jpg" # Using Yakuza 0 as placeholder for "Yakuza Shadows" which doesn't exist
    "farming-simulator-25" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2398860/library_600x900.jpg" # FM25 actual ID
    "wilder-world" = "https://cdn1.epicgames.com/spt-assets/c3a0735492d148e69245592864667554/wilder-world-18i8z.jpg" # Epic asset
    "the-seven-enchantments" = "https://via.placeholder.com/600x900?text=Seven+Enchantments" # Fallback
    "lowlife-forms" = "https://via.placeholder.com/600x900?text=Lowlife+Forms" # Fallback
}

Write-Host "Downloading v2 images..."

foreach ($id in $games.Keys) {
    $url = $games[$id]
    $output = "$imagesDir\$id.jpg"
    
    if (Test-Path $output) { 
        Write-Host "Skipping $id (exists)" -ForegroundColor DarkGray
        continue 
    }

    try {
        Write-Host "Downloading $id..."
        Invoke-WebRequest -Uri $url -OutFile $output -UserAgent "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" -ErrorAction Stop
    } catch {
        Write-Host "Failed to download $id from $url. Using fallback." -ForegroundColor Yellow
        try {
             Invoke-WebRequest -Uri "https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=400&fit=crop" -OutFile $output -ErrorAction SilentlyContinue
        } catch {}
    }
}

Write-Host "Done!"
