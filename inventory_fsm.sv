import game_pkg::*;

module inventory_fsm(
    input logic clk,
    input logic reset,
    input room_t current_room,
    output logic has_sword,
    output logic enchanted_sword,
    output logic has_rescued_pet,
    output logic has_tamed_dragon,
    output logic has_dragon_soul,
    output logic has_dragon_tongue,
    output logic has_yamato_enchanted,
    output logic has_talisman,
    output logic has_yamato
);

    quest_t current_quest, next_quest;

    always_comb begin
        next_quest = current_quest; 

        if (current_quest == NO_QUEST) begin
            if (current_room == TRISH_RM)       next_quest = TRISH_Q;
            else if (current_room == DANTE_RM)  next_quest = DANTE_Q;
            else if (current_room == VERGIL_RM) next_quest = VERGIL_Q;
        end
    end

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_quest <= NO_QUEST;
            has_sword <= 0;
            enchanted_sword <= 0;
            has_rescued_pet <= 0;
            has_talisman <= 0;
            has_dragon_tongue <= 0;
            has_yamato <= 0;
            has_yamato_enchanted <= 0;
            has_dragon_soul <= 0;
            has_tamed_dragon <= 0;
        end 
        else begin
            current_quest <= next_quest;

            if (current_quest == NO_QUEST && next_quest == TRISH_Q) begin
                $display("TRISH: I've lost Mr. Mittens in the Entangled Forest just below the Rapid River...\nTRISH: Can you bring him to me?");
            end
            else if (current_quest == NO_QUEST && next_quest == DANTE_Q) begin
                $display("DANTE: Dude I heard about this awesome area right next to the Secret Sword Stash!\nDANTE: Hall of the Heros or something like that?\nDANTE: I bet if you bring Hairpin there something really cool might happen!");
            end
            else if (current_quest == NO_QUEST && next_quest == VERGIL_Q) begin
                $display("VERGIL: Maybe a lowly scum as yourself can even be useful... \nVERGIL: Take my sword and bring it to the Hall of the Heroes to the west of the Secret Sword Stash. \nVERGIL: Slay the dragon with it and bring its soul to me!");
                $display("Obtained: Yamato"); 
            end

            if (current_room == STASH) begin
					has_sword <= 1;
					if (has_sword == 0) $display("Obtained: Hairpin (Sword)");
				end

            if (current_quest == TRISH_Q) begin
                if (current_room == FOREST && has_sword) begin
                    has_sword <= 0;       
                    has_rescued_pet <= 1; 
                    $display("You hacked through the Entangled Forest and rescued the pet, but lost your sword!");
                    $display("Obtained: Mr. Mittens"); 
                end
                else if (current_room == TRISH_RM && has_rescued_pet) begin
                    has_rescued_pet <= 0; 
                    has_talisman <= 1;    
                    $display("TRISH: Thank you so much!\nTRISH: I don't have anything of use to give you but I have this talisman I found to the east of the Twisty Tunnel.\nTRISH: Maybe if you go there you can find a use for it...");
                    $display("Obtained: Wyverian Talisman"); 
                end
                else if (current_room == WYVERN_NEST && has_talisman) begin
                    has_talisman <= 0;       
                    has_dragon_tongue <= 1;  
                    $display("The Elder Wyverian teaches you the ancient Dragon Tongue for bringing his talisman back!");
                end
					 else if (current_room == DRAGON && has_dragon_tongue) begin
						  $display("DRAGON: Oh..? You know my tongue...\nDRAGON: Then I declare as my student destined to carry the infinite wisdom I hand upon you!");
						  $display("You become the dragon's disciple, living with her until death.");
					 end
            end
            
            else if (current_quest == DANTE_Q) begin
                if (current_room == HALL && has_sword && !enchanted_sword) begin
                    enchanted_sword <= 1;
                    $display("The memories of the great fallen heroes enlightens you and enchants your sword!");
                    $display("Obtained: Dragonslayer");
                end
                else if (current_room == DRAGON && enchanted_sword && !has_tamed_dragon) begin
                    has_tamed_dragon <= 1;
                    $display("The dragon bows down before the you seeing the Dragonslayer in your hand...");
                    $display("You tamed the dragon!"); 
                end
            end

            else if (current_quest == VERGIL_Q) begin
                if (current_room == VERGIL_RM && !has_yamato && !has_yamato_enchanted && !has_dragon_soul) begin
                    has_yamato <= 1;
                end
                else if (current_room == HALL && has_yamato && !has_yamato_enchanted) begin
                    has_yamato_enchanted <= 1;
                    $display("Yamato pulses with dark power in the Hall of Heroes.");
                    $display("Obtained: Enchanted Yamato"); 
                end
                else if (current_room == DRAGON && has_yamato_enchanted && !has_dragon_soul) begin
                    has_dragon_soul <= 1;
                    $display("You absorb the Dragon's Soul directly into Yamato!");
                    $display("Obtained: Dragon Soul"); 
                end
            end
        end
    end

endmodule