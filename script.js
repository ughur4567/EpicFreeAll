
const GAMES_DB = [
  
    {
        id: 'gta-v',
        title: 'Grand Theft Auto V: Premium Edition',
        publisher: 'Rockstar Games',
        image: 'images/gta-v.jpg',
        price: 'Free',
        originalPrice: '$29.99',
        description: 'The Grand Theft Auto V: Premium Edition includes the complete Grand Theft Auto V story experience, free access to the ever-evolving Grand Theft Auto Online.',
        specs: { os: 'Windows 10 64 Bit', cpu: 'Intel Core i5 3470', gpu: 'NVIDIA GTX 660 2GB', ram: '8 GB', storage: '72 GB' }
    },
    {
        id: 'fortnite',
        title: 'Fortnite',
        publisher: 'Epic Games',
        image: 'images/fortnite.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Create, play, and battle with friends for free in Fortnite. Be the last player standing in Battle Royale and Zero Build.',
        specs: { os: 'Windows 10 64-bit', cpu: 'Core i5-7300U 3.5 GHz', gpu: 'Nvidia GTX 960', ram: '8 GB', storage: '26 GB' }
    },
    {
        id: 'rocket-league',
        title: 'Rocket League',
        publisher: 'Psyonix LLC',
        image: 'images/rocket-league.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Download and compete in the high-octane hybrid of arcade-style soccer and vehicular mayhem!',
        specs: { os: 'Windows 7 (64 bit)', cpu: '2.5 GHz Quad core', gpu: 'NVIDIA GeForce GTX 760', ram: '4 GB', storage: '20 GB' }
    },
    {
        id: 'genshin-impact',
        title: 'Genshin Impact',
        publisher: 'COGNOSPHERE',
        image: 'images/genshin-impact.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Embark on a journey across Teyvat to find your lost sibling and seek answers from the Seven Gods of all elements.',
        specs: { os: 'Windows 7 SP1 64-bit', cpu: 'Intel Core i7', gpu: 'NVIDIA GeForce GTX 1060', ram: '16 GB', storage: '30 GB' }
    },
    {
        id: 'valorant',
        title: 'VALORANT',
        publisher: 'Riot Games',
        image: 'images/valorant.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Blend your style and experience on a global, competitive stage. You have 13 rounds to attack and defend your side using sharp gunplay and tactical abilities.',
        specs: { os: 'Windows 10', cpu: 'Intel Core 2 Duo E8400', gpu: 'Intel HD 4000', ram: '4 GB', storage: '20 GB' }
    },
    {
        id: 'cyberpunk-2077',
        title: 'Cyberpunk 2077',
        publisher: 'CD PROJEKT RED',
        image: 'images/cyberpunk-2077.jpg',
        price: '$29.99',
        originalPrice: '$59.99',
        description: 'Cyberpunk 2077 is an open-world, action-adventure RPG set in the megalopolis of Night City, where you play as a cyberpunk mercenary wrapped up in a do-or-die fight for survival.',
        specs: { os: 'Windows 10', cpu: 'Core i7-4790', gpu: 'GTX 1060 6GB', ram: '12 GB', storage: '70 GB' }
    },
    {
        id: 'rdr2',
        title: 'Red Dead Redemption 2',
        publisher: 'Rockstar Games',
        image: 'images/rdr2.jpg',
        price: '$19.79',
        originalPrice: '$59.99',
        description: 'Winner of over 175 Game of the Year Awards and recipient of over 250 perfect scores, RDR2 is the epic tale of outlaw Arthur Morgan and the infamous Van der Linde gang.',
        specs: { os: 'Windows 10 1803', cpu: 'Intel Core i7-4770K', gpu: 'Nvidia GeForce GTX 1060 6GB', ram: '12 GB', storage: '150 GB' }
    },
    {
        id: 'alan-wake-2',
        title: 'Alan Wake 2',
        publisher: 'Epic Games Publishing',
        image: 'images/alan-wake-2.jpg',
        price: '$24.99',
        originalPrice: '$49.99',
        description: 'A string of ritualistic murders threatens Bright Falls, a small-town community surrounded by the Pacific Northwest wilderness.',
        specs: { os: 'Windows 10 64-bit', cpu: 'Intel i5-7600K', gpu: 'GeForce RTX 2060', ram: '16 GB', storage: '90 GB' }
    },
    {
        id: 'fall-guys',
        title: 'Fall Guys',
        publisher: 'Mediatonic',
        image: 'images/fall-guys.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Fall Guys is a free, cross-platform, massively multiplayer, party royale game where you and your fellow contestants compete through escalating rounds of absurd obstacle course chaos.',
        specs: { os: 'Windows 10 64bit', cpu: 'Intel Core i5', gpu: 'NVIDIA GTX 660', ram: '8 GB', storage: '2 GB' }
    },
    {
        id: 'honkai-star-rail',
        title: 'Honkai: Star Rail',
        publisher: 'COGNOSPHERE',
        image: 'images/honkai-star-rail.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'Hop aboard the Astral Express and start your one-way trip across the galaxy!',
        specs: { os: 'Windows 7 SP1', cpu: 'Intel Core i5', gpu: 'Nvidia GeForce GTX 650', ram: '8 GB', storage: '20 GB' }
    },
    {
        id: 'dead-by-daylight',
        title: 'Dead by Daylight',
        publisher: 'Behaviour Interactive',
        image: 'images/dead-by-daylight.jpg', 
        price: 'Free',
        originalPrice: '$19.99',
        description: 'Dead by Daylight is a multiplayer (4vs1) horror game where one player takes on the role of the savage Killer, and the other four players play as Survivors.',
        specs: { os: 'Windows 10 64-bit', cpu: 'Intel Core i3-4170', gpu: 'GeForce GTX 460', ram: '8 GB', storage: '50 GB' }
    },
    {
        id: 'marvel-rivals',
        title: 'Marvel Rivals',
        publisher: 'NetEase Games',
        image: 'images/marvel-rivals.jpg', 
        price: 'Free',
        originalPrice: null,
        description: 'Marvel Rivals is a Super Hero Team-Based PVP Shooter. Assemble an all-star Marvel squad, devise countless strategies by combining powers to form unique Team-Up skills.',
        specs: { os: 'Windows 10', cpu: 'Intel Core i5-6600K', gpu: 'NVIDIA GeForce GTX 1060', ram: '12 GB', storage: '70 GB' }
    },
    {
        id: 'hogwarts-legacy',
        title: 'Hogwarts Legacy',
        publisher: 'Warner Bros. Games',
        image: 'images/hogwarts-legacy.jpg',
        price: '$23.99',
        originalPrice: '$59.99',
        description: 'Hogwarts Legacy is an immersive, open-world action RPG set in the world first introduced in the Harry Potter books.',
        specs: { os: 'Windows 10', cpu: 'Intel Core i5-6600', gpu: 'NVIDIA GeForce GTX 960', ram: '16 GB', storage: '85 GB' }
    },
    {
        id: 'chivalry-2',
        title: 'Chivalry 2',
        publisher: 'Tripwire Interactive',
        image: 'images/chivalry-2.jpg',
        price: '$13.99',
        originalPrice: '$39.99',
        description: 'Return to the ultimate medieval battlefield. Chivalry 2 is a multiplayer first person slasher inspired by epic medieval movie battles.',
        specs: { os: 'Windows 10 64-bit', cpu: 'Intel i3-4370', gpu: 'Nvidia GeForce GTX 660', ram: '8 GB', storage: '20 GB' }
    },
    {
        id: 'among-us',
        title: 'Among Us',
        publisher: 'Innersloth',
        image: 'images/among-us.jpg',
        price: 'Free',
        originalPrice: '$4.99',
        description: 'Play with 4-15 players online or via local WiFi as you attempt to prepare your spaceship for departure, but beware as one or more random players among the Crew are Impostors focused on killing everyone!',
        specs: { os: 'Windows 7 SP1+', cpu: 'SSE2 instruction set support', gpu: 'Nvidia GeForce 8000', ram: '1 GB', storage: '250 MB' }
    },
     {
        id: 'league-of-legends',
        title: 'League of Legends',
        publisher: 'Riot Games',
        image: 'images/league-of-legends.jpg',
        price: 'Free',
        originalPrice: null,
        description: 'A team-based strategy game where two teams of five powerful champions face off to destroy the others base.',
        specs: { os: 'Windows 10', cpu: 'Intel: Core i3-530', gpu: 'GeForce 9600GT', ram: '2 GB', storage: '16 GB' }
    },
    {
        id: 'ready-or-not',
        title: 'Ready or Not',
        publisher: 'VOID Interactive',
        image: 'images/ready-or-not.jpg',
        price: '$29.99',
        originalPrice: '$49.99',
        description: 'Ready or Not is an intense, tactical, first-person shooter that depicts a modern-day world in which SWAT police units are called to defuse hostile and confronting situations.',
        specs: { os: 'Windows 10', cpu: 'Intel Core i5-4430', gpu: 'NVIDIA GeForce GTX 960', ram: '8 GB', storage: '50 GB' }
    },
    {
        id: 'marvels-spider-man-2',
        title: 'Marvel\'s Spider-Man 2',
        publisher: 'Insomniac Games',
        image: 'images/marvels-spider-man-2.jpg',
        price: '$59.99',
        originalPrice: null,
        description: 'Spider-Men, Peter Parker and Miles Morales, return for an exciting new adventure in the critically acclaimed Marvel’s Spider-Man franchise.',
        specs: { os: 'Windows 10', cpu: 'Intel Core i7', gpu: 'NVIDIA RTX 3070', ram: '16 GB', storage: '75 GB' }
    },
    {
        id: 'beamng-drive',
        title: 'BeamNG.drive',
        publisher: 'BeamNG',
        image: 'images/beamng-drive.jpg',
        price: '$24.99',
        originalPrice: null,
        description: 'A dynamic soft-body physics vehicle simulator capable of doing just about anything.',
        specs: { os: 'Windows 10', cpu: 'AMD Ryzen 7 1700', gpu: 'GTX 970', ram: '16 GB', storage: '18 GB' }
    },
    {
        id: 'trine-enchanted',
        title: 'Trine Enchanted Edition',
        publisher: 'Frozenbyte',
        image: 'images/trine-enchanted.jpg',
        price: '$5.99',
        originalPrice: '$14.99',
        description: 'Three Heroes make their way through dangers untold in a fairytale world.',
        specs: { os: 'Windows 7', cpu: '2.0 GHz', gpu: 'ATI Radeon HD 2400', ram: '1 GB', storage: '4 GB' }
    }
];

// --- MASSIVE LIST (Extra Titles) ---
const EXTRA_TITLES_DATA = [
    { id: "ea-sports-fc-26-standard-edition", title: "EA SPORTS FC™ 26 Standard Edition" },
    { id: "crosshair-x", title: "Crosshair X" },
    { id: "crosshair-v2", title: "Crosshair V2" },
    { id: "viewfinder", title: "Viewfinder" },
    { id: "we-were-here-together", title: "We Were Here Together" },
    { id: "naraka-bladepoint", title: "NARAKA: BLADEPOINT" },
    { id: "arc-raiders", title: "ARC Raiders" },
    { id: "farming-simulator-22", title: "Farming Simulator 22" },
    { id: "dead-island-2-ultimate-edition", title: "Dead Island 2 Ultimate Edition" },
    { id: "jotunnslayer-hordes-of-hel", title: "Jotunnslayer: Hordes of Hel" },
    { id: "where-winds-meet", title: "Where Winds Meet" }, 
    { id: "battlefield-6", title: "Battlefield™ 6" },
    { id: "hell-let-loose", title: "Hell Let Loose" },
    { id: "disco-elysium-the-final-cut", title: "Disco Elysium – The Final Cut" },
    { id: "detroit-become-human", title: "Detroit: Become Human" },
    { id: "football-manager-26", title: "Football Manager 26" },
    { id: "thehunter-call-of-the-wild", title: "theHunter: Call of the Wild™" },
    { id: "avatar-frontiers-of-pandora", title: "Avatar: Frontiers of Pandora" },
    { id: "farming-simulator-25", title: "Farming Simulator 25" },
    { id: "pc-building-simulator-2", title: "PC Building Simulator 2" },
    { id: "wildgate", title: "Wildgate" },
    { id: "w-a-n-t-e-d", title: "W.A.N.T.E.D" },
    { id: "trine-2-complete-story", title: "Trine 2: Complete Story" },
    { id: "trine-3-the-artifacts-of-power", title: "Trine 3: The Artifacts of Power" },
    { id: "trine-4-definitive-edition", title: "Trine 4: Definitive Edition" },
    { id: "bult-hunting-simulator", title: "Bult: Hunting Simulator" },
    { id: "emergency-crew-5", title: "Emergency Crew 5" },
    { id: "game-of-fate-3", title: "Game Of Fate 3" },
    { id: "the-seven-enchantments", title: "The Seven Enchantments" },
    { id: "the-krampus-game", title: "The Krampus Game" },
    { id: "codename-medusa", title: "Codename Medusa" },
    { id: "sunblockers", title: "SunBlockers" },
    { id: "poly-plaza-ultimate", title: "Poly Plaza ULTIMATE" },
    { id: "bloodstained-ritual-of-the-night", title: "Bloodstained: Ritual of the Night" },
    { id: "wild-west-saga", title: "Wild West Saga" },
    { id: "the-pedestrian", title: "The Pedestrian" },
    { id: "dronestone", title: "DroneStone" },
    { id: "panic-room-ghosts-of-the-past", title: "Panic Room: Ghosts of the Past" },
    { id: "epic-cards-battle-3", title: "Epic Cards Battle 3" },
    { id: "five-nights-in-saransk", title: "Five Nights in Saransk" },
    { id: "rise-of-the-penguins-2", title: "Rise of the Penguins 2" },
    { id: "kayas-prophecy", title: "Kaya’s Prophecy" },
    { id: "hoomanz", title: "Hoomanz!" },
    { id: "fire-commander", title: "Fire Commander" },
    { id: "nightreaper2", title: "nightreaper2" },
    { id: "tales-from-the-dancing-moon", title: "Tales from the Dancing Moon" },
    { id: "stardash", title: "Stardash" },
    { id: "yooka-replaylee", title: "Yooka-Replaylee" },
    { id: "total-war-three-kingdoms", title: "Total War: THREE KINGDOMS" },
    { id: "kaku-ancient-seal", title: "KAKU: Ancient Seal" },
    { id: "super-b", title: "Super-B" },
    { id: "operation-safe-place-tower-defense", title: "Operation Safe Place Tower Defense" },
    { id: "gloomy-eyes", title: "Gloomy Eyes" },
    { id: "aaero2", title: "Aaero2" },
    { id: "snake-core", title: "Snake Core" },
    { id: "glacier-trail-the-parkour-game", title: "Glacier Trail: The Parkour Game" },
    { id: "kellan-graves-fallen", title: "Kellan Graves: Fallen" },
    { id: "yakuza-shadows-of-new-york", title: "YAKUZA: Shadows of New York" },
    { id: "hotseat-wagons-2", title: "Hotseat Wagons 2" },
    { id: "bloons-td-6", title: "Bloons TD 6" },
    { id: "styx-master-of-shadows", title: "Styx: Master of Shadows" },
    { id: "styx-shards-of-darkness", title: "Styx: Shards of Darkness" },
    { id: "wuthering-waves", title: "Wuthering Waves" },
    { id: "subnautica-2", title: "Subnautica 2" },
    { id: "resident-evil-requiem", title: "Resident Evil Requiem" },
    { id: "lego-batman-legacy", title: "LEGO® Batman™: Legacy of the Dark Knight" },
    { id: "john-carpenters-toxic-commando", title: "John Carpenter’s Toxic Commando" },
    { id: "control-resonant", title: "Control: Resonant" },
    { id: "out-of-words", title: "Out of Words" },
    { id: "tides-of-annihilation", title: "Tides of Annihilation" },
    { id: "mongil-star-dive", title: "MONGIL: STAR DIVE" },
    { id: "arknights-endfield", title: "Arknights: Endfield" },
    { id: "jurassic-park-survival", title: "Jurassic Park: Survival" },
    { id: "lowlife-forms", title: "Lowlife Forms" },
    { id: "the-wolf-among-us-2", title: "The Wolf Among Us 2" },
    { id: "wilder-world", title: "Wilder World" }
];


EXTRA_TITLES_DATA.forEach((data, index) => {
    if(GAMES_DB.find(g => g.title === data.title)) return;
    
    
    const id = data.id || data.title.toLowerCase().replace(/[^a-z0-9]/g, '-');

    GAMES_DB.push({
        id: id,
        title: data.title,
        publisher: index % 3 === 0 ? 'Epic Games Publishing' : (index % 2 === 0 ? 'Indie Dev' : 'AAA Studio'),
        image: `images/${id}.jpg`, 
        price: index % 5 === 0 ? 'Free' : `$${(Math.random() * 50 + 10).toFixed(2)}`,
        originalPrice: index % 5 === 0 ? '$29.99' : null,
        description: `${data.title} is an experience you won't forget. Dive into the action now on the Epic Games Store.`,
        specs: {
            os: 'Windows 10',
            cpu: 'Intel Core i5 or equivalent',
            gpu: 'NVIDIA GTX 1060 or equivalent',
            ram: '8 GB',
            storage: '50 GB'
        }
    });
});
// ------------------------------------------------------------



const LANG = {
    en: {
        store: 'Store',
        library: 'Library',
        support: 'Support',
        signin: 'Sign In',
        free: 'Free',
        featured: 'Featured Games',
        freeGames: 'Free Games',
        baseGame: 'BASE GAME',
        viewMore: 'View More',
        viewAll: 'VIEW ALL',
        download: 'Download',
        reviews: 'User Reviews',
        news: 'Latest News',
        get: 'GET',
        inLibrary: 'IN LIBRARY',
        claimed: 'Game added to your library!'
    },
    es: {
        store: 'Tienda',
        library: 'Biblioteca',
        support: 'Soporte',
        signin: 'Iniciar Sesión',
        free: 'Gratis',
        featured: 'Juegos Destacados',
        freeGames: 'Juegos Gratis',
        baseGame: 'JUEGO BASE',
        viewMore: 'Ver Más',
        viewAll: 'VER TODO',
        download: 'Descargar',
        reviews: 'Reseñas de Usuarios',
        news: 'Últimas Noticias',
        get: 'OBTENER',
        inLibrary: 'EN BIBLIOTECA',
        claimed: '¡Juego añadido a tu biblioteca!'
    },
    tr: {
        store: 'Mağaza',
        library: 'Kütüphane',
        support: 'Destek',
        signin: 'Giriş Yap',
        free: 'Ücretsiz',
        featured: 'Öne Çıkanlar',
        freeGames: 'Ücretsiz Oyunlar',
        baseGame: 'ANA OYUN',
        viewMore: 'Daha Fazla',
        viewAll: 'TÜMÜ',
        download: 'İndir',
        reviews: 'Kullanıcı İncelemeleri',
        news: 'Son Haberler',
        get: 'YÜKLE',
        inLibrary: 'KÜTÜPHANEDE',
        claimed: 'Oyun kütüphanene eklendi!'
    }
};

let currentLang = 'en';

document.addEventListener('DOMContentLoaded', () => {

    const langSelector = document.getElementById('lang-selector');
    if (langSelector) {
        langSelector.addEventListener('change', (e) => {
            currentLang = e.target.value;
            updateLanguage();
        });
    }

    renderGames();
    
 
    renderNews();

   
    if(document.getElementById('game-details-container')) {
        renderGameDetails();
    }
    
   
    if(document.getElementById('library-grid')) {
        renderLibrary();
    }

    
    const user = localStorage.getItem('epic_user');
    const authLink = document.getElementById('auth-link');
    if (user && authLink) {
        authLink.innerText = 'Account';
        authLink.href = '#'; 
    }
    

    const modal = document.getElementById('news-modal');
    const close = document.querySelector('.close-modal');
    if(close && modal) {
        close.onclick = () => modal.style.display = 'none';
        window.onclick = (e) => {
            if (e.target === modal) modal.style.display = 'none';
        }
    }
});

function updateLanguage() {
    const t = LANG[currentLang];
    document.querySelectorAll('[data-i18n]').forEach(el => {
        const key = el.getAttribute('data-i18n');
        if (t[key]) el.innerText = t[key];
    });
    
    renderGames();
    if(document.getElementById('game-details-container')) renderGameDetails();
    if(document.getElementById('library-grid')) renderLibrary();
}

function renderGames() {
    const grid = document.getElementById('featured-grid');
    if (!grid) return;
    
  
    grid.innerHTML = '';
    
    const showAll = grid.classList.contains('expanded');
    const gamesToShow = showAll ? GAMES_DB : GAMES_DB.slice(0, 8); 

    gamesToShow.forEach(game => {
        const card = document.createElement('div');
        card.className = 'game-card';
        card.onclick = () => window.location.href = `game.html?id=${game.id}`;
        
        let priceHtml = '';
        if (game.originalPrice) {
            priceHtml = `<span class="free-badge">${LANG[currentLang].free}</span> <s style="color: #666; font-size: 0.8rem;">${game.originalPrice}</s>`;
        } else {
            priceHtml = `${LANG[currentLang].free}`;
        }

        const publisher = (game.publisher && game.publisher !== 'Indie Dev') ? game.publisher.toUpperCase() : 'INDIE';

      
        const safeImage = `onerror="this.onerror=null;this.src='https://via.placeholder.com/300x400?text=${encodeURIComponent(game.title)}'"`;

        card.innerHTML = `
            <div class="game-image">
                <img src="${game.image}" alt="${game.title}" ${safeImage}>
            </div>
            <div class="game-info">
                <div class="game-publisher">${LANG[currentLang].baseGame}</div>
                <h3 class="game-title">${game.title}</h3>
                <div class="game-publisher" style="margin-bottom:0.2rem; color:#aaa;">${publisher}</div>
                <div class="game-price">${priceHtml}</div>
            </div>
        `;
        grid.appendChild(card);
    });
}

function claimGame(id) {
    localStorage.setItem(`game_${id}`, 'owned');
    alert(LANG[currentLang].claimed);
    renderGameDetails(); 
}

function renderGameDetails() {
    const container = document.getElementById('game-details-container');
    if (!container) return;

    const urlParams = new URLSearchParams(window.location.search);
    const gameId = urlParams.get('id');
    
    
    let game = GAMES_DB.find(g => g.id === gameId);
    
    if (!game) {
        container.innerHTML = '<h2>Game not found</h2><a href="index.html" class="nav-link">Back to Store</a>';
        return;
    }

    const isOwned = localStorage.getItem(`game_${game.id}`) === 'owned';
    const btnText = isOwned ? LANG[currentLang].inLibrary : LANG[currentLang].get;
    const btnDisabled = isOwned ? 'disabled style="background-color: #333; cursor: default; width: 100%; border: none; padding: 1rem; color: #888;"' : 'style="width: 100%; background-color: var(--epic-blue); border: none; padding: 1rem; cursor: pointer; color: white;"';
    const btnAction = isOwned ? '' : `onclick="claimGame('${game.id}')"`;
    
    const publisher = (game.publisher && game.publisher !== 'Indie Dev') ? game.publisher : 'Indie Dev';

    container.innerHTML = `
        <div style="display: flex; gap: 3rem; flex-wrap: wrap;">
            <div style="flex: 2; min-width: 300px;">
                 <h1 style="font-size: 3rem; margin-bottom: 1rem;">${game.title}</h1>
                 
                 <div style="display: flex; gap: 1rem; margin-bottom: 2rem;">
                     <div style="background: #333; padding: 0.2rem 0.5rem; border-radius: 4px;">⭐ 4.8</div>
                     <div style="background: #333; padding: 0.2rem 0.5rem; border-radius: 4px;">Shared World</div>
                     <div style="background: #333; padding: 0.2rem 0.5rem; border-radius: 4px;">Action</div>
                 </div>

                 <div style="margin-bottom: 2rem;">
                    <img src="${game.image}" style="width: 100%; border-radius: 8px; box-shadow: 0 4px 20px rgba(0,0,0,0.5);" onerror="this.onerror=null;this.src='https://via.placeholder.com/800x450?text=${encodeURIComponent(game.title)}'">
                 </div>

                 <div class="game-description" style="margin-bottom: 3rem;">
                     <h2 style="margin-bottom: 1rem; border-bottom: 1px solid #333; padding-bottom: 0.5rem;">About Game</h2>
                     <p style="color: #ccc; line-height: 1.6;">${game.description}</p>
                 </div>

                 <div class="system-requirements">
                     <h2 style="margin-bottom: 1rem; border-bottom: 1px solid #333; padding-bottom: 0.5rem;">System Requirements (Windows)</h2>
                     <div style="background: var(--epic-light-gray); padding: 1.5rem; border-radius: 8px;">
                         <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                              <div>
                                  <strong style="color: #888;">OS</strong>
                                  <div style="margin-top: 0.2rem;">${game.specs.os}</div>
                              </div>
                              <div>
                                  <strong style="color: #888;">Processor</strong>
                                  <div style="margin-top: 0.2rem;">${game.specs.cpu}</div>
                              </div>
                              <div>
                                  <strong style="color: #888;">Memory</strong>
                                  <div style="margin-top: 0.2rem;">${game.specs.ram}</div>
                              </div>
                              <div>
                                  <strong style="color: #888;">Storage</strong>
                                  <div style="margin-top: 0.2rem;">${game.specs.storage}</div>
                              </div>
                              <div style="grid-column: span 2;">
                                  <strong style="color: #888;">Graphics</strong>
                                  <div style="margin-top: 0.2rem;">${game.specs.gpu}</div>
                              </div>
                         </div>
                     </div>
                 </div>
            </div>
            
            <div style="flex: 1; min-width: 250px;">
                 <div style="position: sticky; top: 100px; background: var(--epic-light-gray); padding: 2rem; border-radius: 8px;">
                      <div style="margin-bottom: 2rem; text-align: center;">
                           <div style="font-size: 2rem; margin-bottom: 0.5rem;">${LANG[currentLang].free}</div>
                           ${game.originalPrice ? `<s style="color: #888;">${game.originalPrice}</s>` : ''}
                      </div>
                      
                      <button ${btnAction} class="btn-primary" ${btnDisabled}>${btnText}</button>
                      
                      <div style="margin-top: 1.5rem; font-size: 0.9rem;">
                           <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem; border-bottom: 1px solid #444; padding-bottom: 0.5rem;">
                               <span style="color:#aaa;">Developer</span>
                               <span>${publisher}</span>
                           </div>
                           <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem; border-bottom: 1px solid #444; padding-bottom: 0.5rem;">
                               <span style="color:#aaa;">Publisher</span>
                               <span>${publisher}</span>
                           </div>
                           <div style="display: flex; justify-content: space-between;">
                               <span style="color:#aaa;">Release Date</span>
                               <span>Available Now</span>
                           </div>
                      </div>
                 </div>
            </div>
        </div>
    `;
}


function renderNews() {
    const container = document.getElementById('news-grid');
    if (!container) return;

    const newsData = [
        { 
            title: 'New Free Games Announced', 
            date: 'Jan 15', 
            img: 'https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=400', 
            content: 'We are excited to announce a new lineup of free games for this month! Get ready to explore new worlds and challenge your friends. Bla bla bla this is a detailed description of the news announcement explaining everything you need to know.'
        },
        { 
            title: 'Update 4.0 Live Now', 
            date: 'Jan 12', 
            img: 'https://images.unsplash.com/photo-1538481199705-c710c4e965fc?q=80&w=400',
            content: 'The highly anticipated Update 4.0 is finally here. It brings massive performance improvements, new maps, and a reworked ranking system. Bla bla bla check out the patch notes for full details.'
        },
        { 
            title: 'Community Spotlight', 
            date: 'Jan 10', 
            img: 'https://images.unsplash.com/photo-1511512578047-dfb367046420?q=80&w=400',
            content: 'This week we are highlighting the amazing creations from our community. From fan art to incredible mods, see what players have been up to. Bla bla bla keep sharing your work with us!'
        }
    ];

    container.innerHTML = '';
    newsData.forEach((item, index) => {
        const bg = `
             <div class="news-item" onclick="openNews(${index})" style="background: var(--epic-light-gray); border-radius: 4px; overflow: hidden; cursor: pointer;">
                 <img src="${item.img}" style="width: 100%; height: 150px; object-fit: cover;">
                 <div style="padding: 1rem;">
                     <div style="color: #888; font-size: 0.8rem; margin-bottom: 0.5rem;">${item.date}</div>
                     <h3 style="font-size: 1rem;">${item.title}</h3>
                 </div>
             </div>
        `;
        container.innerHTML += bg;
    });


    window.newsData = newsData; 
}

window.openNews = function(index) {
    const modal = document.getElementById('news-modal');
    const body = document.getElementById('news-modal-body');
    const item = window.newsData[index];

    if(modal && body && item) {
        body.innerHTML = `
            <img src="${item.img}" style="width: 100%; height: 300px; object-fit: cover; border-radius: 8px; margin-bottom: 2rem;">
            <h2 style="font-size: 2rem; margin-bottom: 1rem;">${item.title}</h2>
            <div style="color: #aaa; margin-bottom: 2rem;">${item.date}</div>
            <p style="line-height: 1.8; color: #ccc; font-size: 1.1rem;">${item.content}</p>
            <p style="line-height: 1.8; color: #ccc; font-size: 1.1rem; margin-top: 1rem;">Bla bla bla more details about this news item. We hope you enjoy this update and continue to support the game.</p>
        `;
        modal.style.display = 'block';
    }
}
function login() {
  const email = document.getElementById("email").value;
  const password = document.getElementById("password").value;

  fetch("http://localhost:8080/api/auth/login", {
    method: "POST",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({ email, password })
  })
  .then(r => r.json())
  .then(data => {
    console.log(data);
    if (data.ok) {
      localStorage.setItem("token", data.data.token);
      window.location.href = "index.html";
    }
  });
}

function toggleViewMore() {
    const grid = document.getElementById('featured-grid');
    const btn = document.getElementById('view-more-btn');
    if (grid) {
        grid.classList.toggle('expanded');
        renderGames();
        if (btn) btn.style.display = 'none'; 
    }
}
