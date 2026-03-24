import game_pkg::*;

module room_fsm(
	input logic clk,
	input logic reset,
	input logic N, S, E, W,
	input logic has_sword,
	input logic enchanted_sword,
	input logic has_yamato_enchanted,
	input logic has_rescued_pet,
	input logic has_tamed_dragon,
	input logic has_dragon_soul,
	input logic has_dragon_tongue,
	output room_t current_room
);


	room_t next_room;

	always_ff @(posedge clk or posedge reset) begin
		if (reset) current_room <= CAVE;
		else current_room <= next_room;
		
	end

	always_comb begin
    next_room = current_room; // Default: stay in current room

    case(current_room)
        CAVE:       if (E) next_room = TUNNEL;	
        
        TUNNEL:     if (W) next_room = CAVE;
						  else if (S) next_room = RIVER;
                    else if (E) next_room = WYVERN_NEST; 
                    else if (N) next_room = HOCH;
                    
        HOCH:       if (E) next_room = TRISH_RM;
                    else if (N) next_room = DANTE_RM;
                    else if (W) next_room = VERGIL_RM;
                    else if (S) next_room = TUNNEL;
                    
        TRISH_RM:   if (W) next_room = HOCH;
                    else if (has_rescued_pet) next_room = TRISH_END; 
						  
		  TRISH_END:  if (W) next_room = HOCH;
						  
                    
        DANTE_RM:   if (S) next_room = HOCH;
                    else if (has_tamed_dragon) next_room = DANTE_END;
                    
        VERGIL_RM:  if (E) next_room = HOCH;
                    else if (has_dragon_soul) next_room = VERGIL_END;

        RIVER:      if (N) next_room = TUNNEL;
                    else if (S) next_room = FOREST;
                    else if (W) next_room = STASH;
                    else if (E) next_room = DRAGON;
                    
        FOREST:     if (N) next_room = RIVER;
        
        STASH:      if (E) next_room = RIVER; 
                    else if (W) next_room = HALL; 
                    
        HALL:       if (E) next_room = STASH;
        
        WYVERN_NEST: if (E) next_room = TUNNEL;

        DRAGON:     if (has_sword && !enchanted_sword) next_room = VAULT;
                    else if ((has_sword && enchanted_sword) || has_yamato_enchanted) begin
                        if (W) next_room = RIVER; 
                    end
						  else if (has_dragon_tongue) next_room = WYVERIAN_END;
                    else next_room = GRAVEYARD;
        VAULT:      next_room = VAULT;
        GRAVEYARD:  next_room = GRAVEYARD;
		  WYVERIAN_END: next_room = WYVERIAN_END;
        DANTE_END:  next_room = DANTE_END;
        VERGIL_END: next_room = VERGIL_END;
        default:    next_room = CAVE;
    endcase
end
		
endmodule