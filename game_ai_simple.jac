"""
Simple AI-Enhanced Adventure Game Test
"""

import random;

walker AdventurePlayer {
    has health: int = 100;
    has energy: int = 80;

    can explore with `root entry {
        print("🚶 Player begins adventure with", self.health, "health and", self.energy, "energy");
        if self.energy > 0 {
            self.energy -= 10;
            print("⚡ Energy now:", self.energy);
        }
    }
}

node location {
    has name: str = "Starting Area";
    has visited: bool = False;

    can greet with AdventurePlayer entry {
        if not self.visited {
            self.visited = True;
            print("📍 Welcome to", self.name);
        }
    }
}

# Test the basic structure
with entry {
    # Create locations
    start_location = location(name="Mystical Forest");
    
    # Connect locations
    root ++> start_location;
    
    # Create and spawn player
    player = AdventurePlayer();
    player spawn root;
    
    print("🎮 Simple AI Adventure Game Initialized!");
}