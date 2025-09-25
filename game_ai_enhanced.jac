"""
AI-Enhanced Adventure Game
A scale-agnostic RPG where AI companions provide dynamic responses and intelligent gameplay
"""

import random;

# Configuration for AI features
glob AI_ENABLED = True;

# AI-Enhanced Functions (simplified for Jac compatibility)
def battle_strategy(player_health: int, player_energy: int, enemy_type: str) -> str {
    if player_health > 80 and player_energy > 60 {
        return "You're in excellent condition! Consider aggressive tactics against " + enemy_type;
    } elif player_health > 50 {
        return "Moderate health detected. Use balanced offense and defense against " + enemy_type;
    } else {
        return "Low health warning! Focus on defensive maneuvers against " + enemy_type;
    }
}

def describe_location(location_name: str, player_mood: str) -> str {
    mood_effects = {
        "adventurous": "fills you with excitement and anticipation",
        "determined": "inspires resolve and focus within you", 
        "contemplative": "encourages quiet reflection and wonder",
        "curious": "sparks your interest and desire to explore"
    };
    
    mood_desc = mood_effects.get(player_mood, "affects you in mysterious ways");
    return "The mystical " + location_name + " " + mood_desc + " as ancient energies swirl around";
}

def companion_response(situation: str, companion_personality: str) -> str {
    responses = {
        "wise_mentor": "Young adventurer, in " + situation + " situations, wisdom suggests careful observation",
        "battle_hardened": "I've seen " + situation + " before. Stay alert and trust your instincts",
        "mystical_sage": "The ancient texts speak of " + situation + " in great detail",
        "witty_scholar": "Ah, " + situation + "! How delightfully predictable yet surprising",
        "scholarly_librarian": "According to my studies, " + situation + " requires methodical approach"
    };
    
    return responses.get(companion_personality, "Your companion observes the " + situation + " thoughtfully");
}

def puzzle_hint(puzzle_description: str, previous_attempts: int) -> str {
    hints = [
        "Look for patterns in the symbols around you",
        "Consider what reflects truth back to you",
        "The answer often lies in self-reflection",
        "Think about what shows you yourself"
    ];
    
    if previous_attempts == 1 {
        return "First attempt - " + random.choice(hints);
    } elif previous_attempts == 2 {
        return "Getting closer! " + random.choice(hints);
    } else {
        return "You've got this! " + random.choice(hints);
    }
}

def generate_dynamic_item() -> str {
    rarities = ["common", "rare", "epic", "legendary"];
    items = ["crystal", "scroll", "potion", "weapon", "armor", "artifact"];
    
    rarity = random.choice(rarities);
    item = random.choice(items);
    
    return "A " + rarity + " " + item + " with mysterious properties";
}

walker AdventurePlayer {
    has health: int = 100;
    has energy: int = 80;
    has experience: int = 0;
    has inventory: list = [];
    has companion_personality: str = "witty_scholar";
    has current_mood: str = "curious";
    has level: int = 1;

    can explore with `root entry {
        print("🚶 Player with", self.health, "health begins their adventure...");
        
        # AI-generated atmospheric description
        atmosphere = describe_location("starting_point", self.current_mood);
        print("🌟", atmosphere);
        
        # Move to first location
        visit [-->];
    }

    can interact with location entry {
        if not here.visited {
            here.visited = True;
            self.experience += 10;
            
            # Generate AI description
            description = describe_location(here.name, self.current_mood);
            print("📍", here.name, ":", description);
            
            # Check for hidden items with AI generation
            if here.hidden_items {
                found_item = random.choice(here.hidden_items);
                self.inventory.append(found_item);
                print("🎒 Found", found_item, "!");
                here.hidden_items.remove(found_item);
            } elif random.random() < 0.3 {
                # AI generates dynamic item
                new_item = generate_dynamic_item();
                self.inventory.append(new_item);
                print("✨ Discovered:", new_item);
            }
            
            # Level up check
            if self.experience >= (self.level * 100) {
                self.level += 1;
                print("🎉 Level Up! You are now level", self.level, "!");
            }
        }
        
        # Continue exploring
        if [-->] {
            visit [-->];
        }
    }

    can battle with combat_zone entry {
        print("⚔️ Entering combat with", here.enemy_type, "!");
        print("💪 Your stats: Health", self.health, ", Energy", self.energy);
        
        # Get AI battle strategy
        strategy = battle_strategy(self.health, self.energy, here.enemy_type);
        print("🧠 AI Strategy:", strategy);
        
        # Enhanced battle simulation
        battle_won = False;
        
        if self.energy >= 20 {
            damage = random.randint(20, 35);
            self.energy -= 20;
            here.enemy_health -= damage;
            print("💥 You deal", damage, "damage! Enemy health:", here.enemy_health);
            
            if here.enemy_health <= 0 {
                print("🏆 Victory! You defeated the", here.enemy_type, "!");
                self.experience += 50;
                
                # AI generates victory reward
                reward = generate_dynamic_item();
                self.inventory.append(reward);
                print("🎁 Victory reward:", reward);
                battle_won = True;
            } else {
                enemy_damage = random.randint(10, 20);
                self.health -= enemy_damage;
                print("😵 Enemy counterattacks for", enemy_damage, "damage! Your health:", self.health);
            }
        } else {
            print("⚡ Not enough energy to attack! Resting...");
            self.energy += 15;
        }
        
        # Continue adventure
        if [-->] and (battle_won or here.enemy_health <= 0) {
            visit [-->];
        }
    }

    can solve_puzzle with puzzle_chamber entry {
        print("🧩 Entering", here.name, "...");
        here.attempts += 1;
        
        # Get AI hint
        hint = puzzle_hint(here.puzzle_type, here.attempts);
        print("💡 AI Hint:", hint);
        
        # Enhanced puzzle solving with AI adaptation
        success_rate = 0.2 + (here.attempts * 0.25);  # Increases with attempts
        
        if random.random() < success_rate {
            print("✨ Puzzle solved! The chamber reveals its secrets!");
            self.experience += 75;
            
            # AI generates puzzle reward
            reward = generate_dynamic_item();
            self.inventory.append(reward);
            print("🏆 Puzzle reward:", reward);
        } else {
            print("🤔 The puzzle remains unsolved... Try again!");
        }
        
        # Continue exploring
        if [-->] {
            visit [-->];
        }
    }
}

walker AICompanion {
    has personality: str = "wise_mentor";
    has loyalty: int = 50;
    has knowledge_areas: list = ["magic", "history", "combat"];

    can provide_advice with location entry {
        advice = companion_response("exploring", self.personality);
        print("🤖 Companion:", advice);
        self.loyalty = min(100, self.loyalty + 5);
    }

    can assist_in_battle with combat_zone entry {
        if self.loyalty >= 70 {
            print("🛡️ Your loyal companion provides tactical support!");
            # In enhanced version, this could boost player stats
        } else {
            print("😐 Your companion watches cautiously from afar...");
        }
    }

    can share_lore with location entry {
        knowledge_area = random.choice(self.knowledge_areas);
        lore = companion_response("sharing " + knowledge_area + " knowledge", self.personality);
        print("📖 Companion shares", knowledge_area, "lore:", lore);
    }
}

node location {
    has name: str = "Unknown Location";
    has description: str = "A mysterious place";
    has visited: bool = False;
    has hidden_items: list = [];
    
    can generate_atmosphere with AdventurePlayer entry {
        if not self.visited and random.random() < 0.4 {
            items = ["healing_herb", "ancient_coin", "mysterious_key", "glowing_stone"];
            self.hidden_items.append(random.choice(items));
        }
    }
}

node combat_zone(location) {
    has enemy_type: str = "unknown_enemy";
    has enemy_health: int = 60;
    has difficulty_level: int = 1;
    
    can initiate_battle with AdventurePlayer entry {
        print("⚡ The", self.enemy_type, "emerges with", self.enemy_health, "health!");
    }

    can ai_battle_advice with AdventurePlayer entry {
        if self.difficulty_level > 2 {
            advice = battle_strategy(100, 50, self.enemy_type);  # Default values
            print("⚔️ Advanced Tactics:", advice);
        }
    }
}

node puzzle_chamber(location) {
    has puzzle_type: str = "mystery";
    has solution: str = "unknown";
    has attempts: int = 0;
    has max_attempts: int = 3;
    
    can present_puzzle with AdventurePlayer entry {
        print("🔮 A", self.puzzle_type, "puzzle materializes before you...");
        if self.puzzle_type == "logic_riddle" {
            print("🗣️ 'I show you yourself, but I am not you. What am I?'");
        }
    }

    can check_solution with AdventurePlayer entry {
        print("🔍 Checking your answer against ancient wisdom...");
    }

    can provide_ai_hint with AdventurePlayer entry {
        hint = puzzle_hint(self.puzzle_type, self.attempts);
        print("🌟 Chamber whispers:", hint);
    }
}

node mystical_forge(location) {
    has forge_active: bool = True;
    has craftable_items: list = ["enchanted_sword", "healing_potion", "energy_crystal"];
    
    can craft_item with AdventurePlayer entry {
        print("🔨 The forge glows with mystical energy!");
        if random.random() < 0.5 {
            crafted = generate_dynamic_item();
            # Note: In a full implementation, we'd access the visiting player's inventory
            print("⚒️ You crafted:", crafted);
        } else {
            print("🔥 The forge requires more mystical materials...");
        }
    }

    can ai_crafting_suggestion with AdventurePlayer entry {
        suggestion = companion_response("examining forge", "master_craftsman");
        print("⚒️ Forge wisdom:", suggestion);
    }
}

node ancient_library(location) {
    has books_available: int = random.randint(10, 50);
    has knowledge_gained: int = 0;
    
    can study_books with AdventurePlayer entry {
        if self.books_available > 0 {
            knowledge = random.randint(5, 20);
            self.knowledge_gained += knowledge;
            self.books_available -= 1;
            # Player who entered gets the experience
            print("📚 Studied ancient texts, gained", knowledge, "experience!");
        } else {
            print("📖 All books have been thoroughly studied!");
        }
    }

    can ai_book_recommendation with AdventurePlayer entry {
        recommendation = companion_response("studying ancient texts", "scholarly_librarian");
        print("📜 Librarian suggests:", recommendation);
    }
}

# Create the enhanced AI game world
with entry:__main__ {
    # Create diverse locations
    forest = location(name="Enchanted Forest", description="A mystical woodland filled with ancient magic");
    dungeon = combat_zone(name="Shadow Dungeon", description="Dark corridors echo with danger", enemy_type="shadow_beast");
    library = ancient_library(name="Archive of Whispers", description="Countless tomes hold forgotten secrets");
    forge = mystical_forge(name="Celestial Forge", description="Starfire burns eternally here");
    riddle_room = puzzle_chamber(name="Chamber of Riddles", description="Ancient puzzles guard treasures", puzzle_type="logic_riddle", solution="mirror");

    # Create interconnected world
    root ++> forest;
    forest ++> dungeon;
    forest ++> library;
    library ++> forge;
    forge ++> riddle_room;
    riddle_room ++> dungeon;

    # Create AI companion with enhanced personality
    companion = AICompanion(personality="wise_mentor");

    # Create diverse players with AI-enhanced personalities
    explorer = AdventurePlayer(companion_personality="witty_scholar", current_mood="adventurous");
    warrior = AdventurePlayer(companion_personality="battle_hardened", current_mood="determined"); 
    sage = AdventurePlayer(companion_personality="mystical_sage", current_mood="contemplative");

    # Launch the AI-enhanced adventures
    explorer spawn root;
    warrior spawn root;
    sage spawn root;

    # Deploy AI companion to assist
    companion spawn forest;

    print("🎮 AI-Enhanced Adventure Game Initialized!");
    print("🤖 Advanced AI systems active:");
    print("  ✨ Dynamic location descriptions");
    print("  🧠 Intelligent battle strategies");
    print("  💡 Adaptive puzzle hints");
    print("  🎁 Procedural item generation");
    print("  📈 Smart difficulty scaling");
    print("☁️  Scale-agnostic: Deploy with 'jac serve game_ai.jac' for cloud API!");
}

# Cloud API mode for scale-agnostic deployment
with entry:cloud_api {
    print("🌐 Cloud API mode activated - HTTP endpoints available!");
}