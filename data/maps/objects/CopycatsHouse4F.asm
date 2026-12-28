        object_const_def
        const_export COPYCATSHOUSE4F_NPC

CopycatsHouse4F_Object:
        db $16 ; border block

        def_warp_events
        warp_event  7,  0, COPYCATS_HOUSE_3F, 2
        warp_event  0,  0, COPYCATS_HOUSE_5F, 1

        def_bg_events

        def_object_events
        object_event  4,  4, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_COPYCATSHOUSE4F_NPC

        def_warps_to COPYCATS_HOUSE_4F
