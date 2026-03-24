package game_pkg;
    
    typedef enum {
        CAVE, TUNNEL, RIVER, STASH, DRAGON, VAULT, GRAVEYARD,
        HOCH, TRISH_RM, DANTE_RM, VERGIL_RM,
        FOREST, WYVERN_NEST, HALL,
        TRISH_END, DANTE_END, VERGIL_END, WYVERIAN_END
    } room_t;

    typedef enum {
        NO_QUEST,
        TRISH_Q,
        DANTE_Q,
        VERGIL_Q
    } quest_t;

endpackage