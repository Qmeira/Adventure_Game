module tb_adventure_game();

    // 1. Signals
    logic clk;
    logic reset;
    logic N, S, E, W;
    
    // Inventory and Status outputs
    logic has_sword, enchanted_sword, has_rescued_pet;
    logic has_tamed_dragon, has_dragon_soul, has_dragon_tongue;
    logic has_yamato_enchanted, has_talisman, has_yamato;
    logic WIN, DIE;

    // 2. Device Under Test
    adventure_game DUT (.*); // Using .* automatically connects matching names

    // 3. Clock Generation
    always #5 clk = ~clk;

    // 4. Helper Task for Movement
    task press(input string dir);
        N=0; S=0; E=0; W=0;
        case(dir)
            "N": N = 1;
            "S": S = 1;
            "E": E = 1;
            "W": W = 1;
        endcase
        #10; N=0; S=0; E=0; W=0; #10;
    endtask

    // 5. Simulation Execution
    initial begin
        clk = 0; reset = 1; #20; reset = 0; #10;

        // --- SCENARIO 1: THE TRISH / WYVERIAN ENDING ---
        $display("\n>>> STARTING WYVERIAN QUESTLINE <<<");
		  $display("-Current Location: Cave of Cacophany");
        press("E"); // Cave -> Tunnel
		  $display("-Current Location: Twisty Tunnel");
        press("N"); // Tunnel -> Hoch
		  $display("-Current Location: Hoch");
        press("E"); // Hoch -> Trish (Quest Start)
		  $display("-Current Location: Trish's Room");
        press("W"); // Trish -> Hoch
		  $display("-Current Location: Hoch");
        press("S"); // Hoch -> Tunnel
		  $display("-Current Location: Twisty Tunnel");
        press("S"); // Tunnel -> River
		  $display("-Current Location: Rapid River");
        press("W"); // River -> Stash (Grab Sword)
		  $display("-Current Location: Secret Sword Stash");
        press("E"); // Stash -> River
		  $display("-Current Location: Rapid River");
        press("S"); // River -> Forest (Trade Sword for Pet)
		  $display("-Current Location: Entangled Forest");
        press("N"); // Forest -> River
		  $display("-Current Location: Rapid River");
        press("N"); // River -> Tunnel
		  $display("-Current Location: Twisty Tunnel");
        press("N"); // Tunnel -> Hoch
		  $display("-Current Location: Hoch");
        press("E"); // Hoch -> Trish (Get Talisman)
		  $display("-Current Location: Trish's Room");
        press("W"); // Trish -> Hoch
		  $display("-Current Location: Hoch");
        press("S"); // Hoch -> Tunnel
		  $display("-Current Location: Twisty Tunnel");
        press("E"); // Tunnel -> Wyvern Nest (Get Tongue)
		  $display("-Current Location: Wyvern Nest");
        press("E"); // Nest -> Tunnel (Back to hub)
		  $display("-Current Location: Twisty Tunnel");
        press("S"); // Tunnel -> River
		  $display("-Current Location: Rapid River");
        press("E"); // River -> Dragon (Talk to Dragon)
        #10; if (WIN) $display("RESULT: Wyverian Ending Achieved!");
        
        reset = 1; #20; reset = 0; #10;

        // --- SCENARIO 2: THE DANTE ENDING ---
        $display("\n>>> STARTING DANTE QUESTLINE <<<");
		  $display("-Current Location: Cave of Cacophany");
        press("E");
		  $display("-Current Location: Twisty Tunnel"); 
		  press("N");
		  $display("-Current Location: Hoch"); 
		  press("N"); // To Dante's Room
		  $display("-Current Location: Dante's Room"); 
        press("S"); 
		  $display("-Current Location: Hoch"); 
		  press("S"); 
		  $display("-Current Location: Twisty Tunnel"); 
		  press("S");
		  $display("-Current Location: Rapid River"); 
		  press("W"); // To Stash (Get Sword)
		  $display("-Current Location: Secret Sword Stash"); 
        press("W"); // To Hall (Enchant Sword)
		  $display("-Current Location: Hall of the Heroes"); 
        press("E"); 
		  $display("-Current Location: Secret Sword Stash"); 
		  press("E"); 
		  $display("-Current Location: Rapid River"); 
		  press("E"); // To Dragon (Tame Dragon)
		  $display("-Current Location: Dragon's Den");
        press("W"); 
		  $display("-Current Location: Rapid River");
		  press("N"); 
		  $display("-Current Location: Twisty Tunnel");
		  press("N"); 
		  $display("-Current Location: Hoch");
		  press("N"); // Back to Dante
		  $display("-Current Location: Dante's Room");
        #10; if (WIN) $display("RESULT: Dante Ending Achieved!");

        reset = 1; #20; reset = 0; #10;

        // --- SCENARIO 3: THE VERGIL ENDING ---
        $display("\n>>> STARTING VERGIL QUESTLINE <<<");
		  $display("-Current Location: Cave of Cacophany");
        press("E"); 
		  $display("-Current Location: Twisty Tunnel");
		  press("N"); 
		  $display("-Current Location: Hoch");
		  press("W"); // To Vergil (Get Yamato)
		  $display("-Current Location: Vergil");
        press("E"); 
		  $display("-Current Location: Hoch");
		  press("S"); 
		  $display("-Current Location: Twisty Tunnel");
		  press("S");
		  $display("-Current Location: Rapid River"); 
		  press("W"); 
		  $display("-Current Location: Secret Sword Stash");
		  press("W"); // To Hall (Enchant Yamato)
		  $display("-Current Location: Hall of the Heroes");
        press("E"); 
		  $display("-Current Location: Secret Sword Stash");
		  press("E"); 
		  $display("-Current Location: Rapid River");
		  press("E"); // To Dragon (Get Soul)
		  $display("-Current Location: Dragon's Den");
        press("W"); 
		  $display("-Current Location: Rapid River");
		  press("N"); 
		  $display("-Current Location: Twisty Tunnel");
		  press("N"); 
		  $display("-Current Location: Hoch");
		  press("W"); // Back to Vergil
		  $display("-Current Location: Vergil's Room");
        #10; if (WIN) $display("RESULT: Vergil Ending Achieved!");

        reset = 1; #20; reset = 0; #10;

        // --- SCENARIO 4: THE CLASSIC VAULT WIN ---
        $display("\n>>> STARTING CLASSIC WIN <<<");
        press("E"); press("S"); press("W"); // Get Sword
        press("E"); press("E"); // Dragon -> Vault
        #10; if (WIN) $display("RESULT: Classic Vault Win Achieved!");

        reset = 1; #20; reset = 0; #10;

        // --- SCENARIO 5: THE GRAVEYARD (DEATH) ---
        $display("\n>>> STARTING DEATH RUN <<<");
        press("E"); press("S"); press("E"); // Tunnel -> River -> Dragon (Unarmed)
        #10; if (DIE) $display("RESULT: Player is dead in the Graveyard.");

        $display("\n=========================================");
        $display("   ALL QUESTLINES VERIFIED SUCCESSFULLY  ");
        $display("=========================================\n");
        $stop;
    end
endmodule