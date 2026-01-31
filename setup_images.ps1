$imagesDir = "$PSScriptRoot\images"
if (!(Test-Path $imagesDir)) { New-Item -ItemType Directory -Force -Path $imagesDir }

# Map of Game ID to URL (Steam Library Assets)
# Standard format: https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/{APPID}/library_600x900.jpg

$games = @{
    "gta-v" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/271590/library_600x900.jpg"
    "fortnite" = "https://upload.wikimedia.org/wikipedia/en/a/a3/Fortnite_cover_art.jpg" # Epic Exclusive, using Wiki high-res
    "rocket-league" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/252950/library_600x900.jpg"
    "genshin-impact" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2358720/library_600x900.jpg" # Genshin on Steam
    "valorant" = "https://upload.wikimedia.org/wikipedia/en/f/fb/Valorant_cover_art.jpg" # Riot exclusive
    "cyberpunk-2077" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/library_600x900.jpg"
    "rdr2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1174180/library_600x900.jpg"
    "alan-wake-2" = "https://upload.wikimedia.org/wikipedia/en/e/ed/Alan_Wake_2_box_art.jpg" # Epic Exclusive
    "fall-guys" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1097150/library_600x900.jpg"
    "honkai-star-rail" = "https://upload.wikimedia.org/wikipedia/en/4/41/Honkai_Star_Rail_cover.jpg" # External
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
    
    # Extra Titles (Mapped to Real App IDs where possible, else placeholder IDs or URLs)
    "ea-sports-fc-26-standard-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2669320/library_600x900.jpg" # Using FC 25 as placeholder
    "crosshair-x" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1366800/library_600x900.jpg"
    "crosshair-v2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1366800/library_600x900.jpg" # Reuse
    "viewfinder" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1382070/library_600x900.jpg"
    "we-were-here-together" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/865360/library_600x900.jpg"
    "naraka-bladepoint" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1203220/library_600x900.jpg"
    "arc-raiders" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1808500/library_600x900.jpg"
    "farming-simulator-22" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1248130/library_600x900.jpg"
    "dead-island-2-ultimate-edition" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/934700/library_600x900.jpg"
    "jotunnslayer-hordes-of-hel" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2635670/library_600x900.jpg"
    "battlefield-6" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1517290/library_600x900.jpg" # BF 2042 as placeholder
    "hell-let-loose" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/686810/library_600x900.jpg"
    "disco-elysium-the-final-cut" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/632470/library_600x900.jpg"
    "detroit-become-human" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1222140/library_600x900.jpg"
    "football-manager-26" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2252570/library_600x900.jpg" # FM 24
    "thehunter-call-of-the-wild" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/518790/library_600x900.jpg"
    "avatar-frontiers-of-pandora" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2840770/library_600x900.jpg"
    "pc-building-simulator-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/621060/library_600x900.jpg" # PCBS 1 as fallback or Epic exclusive placeholder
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
    "subnautica-2" = "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/848450/library_600x900.jpg" # Below Zero
    "jurassic-park-survival" = "https://upload.wikimedia.org/wikipedia/en/e/e1/Jurassic_Park_Survival_cover.jpg"
    "the-wolf-among-us-2" = "https://upload.wikimedia.org/wikipedia/en/9/99/The_Wolf_Among_Us_2_cover_art.jpg"
}

Write-Host "Downloading images..."

foreach ($id in $games.Keys) {
    $url = $games[$id]
    $output = "$imagesDir\$id.jpg"
    
    # Skip if exists
    if (Test-Path $output) { continue }

    try {
        Write-Host "Downloading $id..."
        # UserAgent is critical for some sites like Wikipedia
        Invoke-WebRequest -Uri $url -OutFile $output -UserAgent "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" -ErrorAction Stop
    } catch {
        Write-Host "Failed to download $id from $url. Using fallback." -ForegroundColor Yellow
        # Fallback to generic if specific fails
        try {
             Invoke-WebRequest -Uri "https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=400&fit=crop" -OutFile $output -ErrorAction SilentlyContinue
        } catch {}
    }
}

Write-Host "Done!"
