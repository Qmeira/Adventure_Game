import game_pkg::*;

module adventure_game(
    input logic clk,
    input logic reset,
    input logic N, S, E, W, // D, V, T removed!
    
    // Inventory outputs for Wave Window
    output logic has_sword,
    output logic enchanted_sword,
    output logic has_rescued_pet,
    output logic has_tamed_dragon,
    output logic has_dragon_soul,
    output logic has_dragon_tongue,
    output logic has_yamato_enchanted,
    output logic has_talisman,
    output logic has_yamato,
    
    output logic WIN,
    output logic DIE
);

    room_t current_room_wire;
    
    room_fsm U1_Room(
        .clk(clk), .reset(reset),
        .N(N), .S(S), .E(E), .W(W), 
        .has_sword(has_sword),
        .enchanted_sword(enchanted_sword),
        .has_yamato_enchanted(has_yamato_enchanted),
        .has_rescued_pet(has_rescued_pet),
        .has_tamed_dragon(has_tamed_dragon),
        .has_dragon_soul(has_dragon_soul),
        .has_dragon_tongue(has_dragon_tongue),
        .current_room(current_room_wire)
    );
    
    inventory_fsm U2_Inventory(
        .clk(clk), .reset(reset),
        .current_room(current_room_wire),
        .has_sword(has_sword),
        .enchanted_sword(enchanted_sword),
        .has_rescued_pet(has_rescued_pet),
        .has_tamed_dragon(has_tamed_dragon),
        .has_dragon_soul(has_dragon_soul),
        .has_dragon_tongue(has_dragon_tongue),
        .has_yamato_enchanted(has_yamato_enchanted),
        .has_talisman(has_talisman),
        .has_yamato(has_yamato)
    );
    
    assign WIN = (current_room_wire == VAULT) || 
                 (current_room_wire == WYVERIAN_END) || 
                 (current_room_wire == DANTE_END) || 
                 (current_room_wire == VERGIL_END);
                 
    assign DIE = (current_room_wire == GRAVEYARD);
    
endmodule