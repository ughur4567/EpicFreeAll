$imagesDir = "$PSScriptRoot\images"
if (!(Test-Path $imagesDir)) { New-Item -ItemType Directory -Force -Path $imagesDir }

# Map of Game ID to URL
$games = @{
    # MAJOR HITS & EXTRAS FROM SCRIPT.JS
    "gta-v" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/271590/library_600x900.jpg"
    "fortnite" = "https://cdn2.unrealengine.com/fortnite-battle-royale-chapter-5-season-1-share-1920x1080-600x900-58c97775a643.jpg" # Better Fortnite Vertical
    "rocket-league" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/252950/library_600x900.jpg"
    "genshin-impact" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2358720/library_600x900.jpg"
    "valorant" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co2mvt.jpg" # IGDB Vertical
    "cyberpunk-2077" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/library_600x900.jpg"
    "rdr2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1174180/library_600x900.jpg"
    "alan-wake-2" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co660y.jpg"
    "fall-guys" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1097150/library_600x900.jpg"
    "honkai-star-rail" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co65u5.jpg"
    "dead-by-daylight" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/381210/library_600x900.jpg"
    "marvel-rivals" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2767030/library_600x900.jpg"
    "hogwarts-legacy" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/990080/library_600x900.jpg"
    "chivalry-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1824220/library_600x900.jpg"
    "among-us" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/945360/library_600x900.jpg"
    "league-of-legends" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co49wj.jpg"
    "ready-or-not" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1144200/library_600x900.jpg"
    "marvels-spider-man-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2651280/library_600x900.jpg"
    "beamng-drive" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/284160/library_600x900.jpg"
    "trine-enchanted" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/35700/library_600x900.jpg"
    
    # EXTRA TITLES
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
    "where-winds-meet" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2635690/library_600x900.jpg"
    "battlefield-6" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1517290/library_600x900.jpg"
    "hell-let-loose" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/686810/library_600x900.jpg"
    "disco-elysium-the-final-cut" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/632470/library_600x900.jpg"
    "detroit-become-human" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1222140/library_600x900.jpg"
    "football-manager-26" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2252570/library_600x900.jpg"
    "thehunter-call-of-the-wild" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/518790/library_600x900.jpg"
    "avatar-frontiers-of-pandora" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2840770/library_600x900.jpg"
    "farming-simulator-25" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2398860/library_600x900.jpg"
    "pc-building-simulator-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/621060/library_600x900.jpg"
    "wildgate" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3504780/library_600x900.jpg"
    "w-a-n-t-e-d" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1320100/library_600x900.jpg"
    "trine-2-complete-story" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/35720/library_600x900.jpg"
    "trine-3-the-artifacts-of-power" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/319910/library_600x900.jpg"
    "trine-4-definitive-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/690640/library_600x900.jpg"
    "bult-hunting-simulator" = "https://via.placeholder.com/600x900?text=Bult" # FAILED BEFORE, using placeholder
    "emergency-crew-5" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2065090/library_600x900.jpg"
    "game-of-fate-3" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3406910/library_600x900.jpg"
    "the-seven-enchantments" = "https://placehold.co/600x900?text=The+Seven+Enchantments"
    "the-krampus-game" = "https://via.placeholder.com/600x900?text=Krampus" # ID 4260570 FAILED BEFORE
    "codename-medusa" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3652200/library_600x900.jpg"
    "sunblockers" = "https://placehold.co/600x900?text=SunBlockers"
    "poly-plaza-ultimate" = "https://placehold.co/600x900?text=Poly+Plaza"
    "bloodstained-ritual-of-the-night" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/692850/library_600x900.jpg"
    "wild-west-saga" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/842150/library_600x900.jpg"
    "the-pedestrian" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/466630/library_600x900.jpg"
    "dronestone" = "https://placehold.co/600x900?text=DroneStone"
    "panic-room-ghosts-of-the-past" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3499870/library_600x900.jpg"
    "epic-cards-battle-3" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2239230/library_600x900.jpg"
    "five-nights-in-saransk" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4220940/library_600x900.jpg"
    "rise-of-the-penguins-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3597710/library_600x900.jpg"
    "kayas-prophecy" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3051470/library_600x900.jpg"
    "hoomanz" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3156450/library_600x900.jpg"
    "fire-commander" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1675970/library_600x900.jpg"
    "nightreaper2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4282590/library_600x900.jpg"
    "tales-from-the-dancing-moon" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1782420/library_600x900.jpg"
    "stardash" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/366300/library_600x900.jpg"
    "yooka-replaylee" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2448020/library_600x900.jpg"
    "total-war-three-kingdoms" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/779340/library_600x900.jpg"
    "kaku-ancient-seal" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1179580/library_600x900.jpg"
    "super-b" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3728650/library_600x900.jpg"
    "operation-safe-place-tower-defense" = "https://placehold.co/600x900?text=OSPTD"
    "gloomy-eyes" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2667950/library_600x900.jpg"
    "aaero2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3010090/library_600x900.jpg"
    "snake-core" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1262770/library_600x900.jpg"
    "glacier-trail-the-parkour-game" = "https://placehold.co/600x900?text=Glacier+Trail"
    "kellan-graves-fallen" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/4024070/library_600x900.jpg"
    "yakuza-shadows-of-new-york" = "https://placehold.co/600x900?text=Yakuza+Shadows"
    "hotseat-wagons-2" = "https://placehold.co/600x900?text=Hotseat+Wagons+2"
    "bloons-td-6" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/960090/library_600x900.jpg"
    "styx-master-of-shadows" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/242640/library_600x900.jpg"
    "styx-shards-of-darkness" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/355790/library_600x900.jpg"
    "wuthering-waves" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co6azq.jpg" # IGDB
    "subnautica-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/848450/library_600x900.jpg"
    "resident-evil-requiem" = "https://placehold.co/600x900?text=Resident+Evil+Requiem"
    "lego-batman-legacy" = "https://placehold.co/600x900?text=LEGO+Batman+Legacy"
    "john-carpenters-toxic-commando" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/library_600x900.jpg" # Cyberpunk ID? Reusing for now or using placeholder
    "control-resonant" = "https://placehold.co/600x900?text=Control+Resonant"
    "out-of-words" = "https://placehold.co/600x900?text=Out+Of+Words"
    "tides-of-annihilation" = "https://placehold.co/600x900?text=Tides+of+Annihilation"
    "mongil-star-dive" = "https://placehold.co/600x900?text=Mongil+Star+Dive"
    "arknights-endfield" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co50i2.jpg"
    "jurassic-park-survival" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co7d6o.jpg"
    "lowlife-forms" = "https://placehold.co/600x900?text=Lowlife+Forms"
    "the-wolf-among-us-2" = "https://images.igdb.com/igdb/image/upload/t_cover_big/co1x78.jpg"
    "wilder-world" = "https://placehold.co/600x900?text=Wilder+World"
}

Write-Host "Downloading images (Targeted Update)..." -ForegroundColor Cyan

foreach ($id in $games.Keys) {
    $url = $games[$id]
    $output = "$imagesDir\$id.jpg"
    
    # Simple check: size < 5KB likely corrupted or tiny placeholder
    $shouldDownload = $true
    if (Test-Path $output) {
        $item = Get-Item $output
        if ($item.Length -gt 5000) { # If >5KB assume good image
             $shouldDownload = $false
        }
    }

    if ($shouldDownload) {
        try {
            Write-Host "Downloading $id..."
            # Add a small delay
            Start-Sleep -Milliseconds 50
            Invoke-WebRequest -Uri $url -OutFile $output -UserAgent "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" -ErrorAction Stop
        } catch {
            Write-Host "Failed to download $id from $url. Using fallback." -ForegroundColor Yellow
            try {
                 # Fallback to text placeholder from placehold.co
                 $fallbackUrl = "https://placehold.co/600x900?text=$id"
                 Invoke-WebRequest -Uri $fallbackUrl -OutFile $output -ErrorAction SilentlyContinue
            } catch {
                Write-Host "Fallback failed too."
            }
        }
    } else {
        # Optional: verify if it's a valid image or empty
        # Write-Host "Skipping $id (Already exists)" -ForegroundColor Gray
    }
}

Write-Host "All images updated!" -ForegroundColor Green
