        object_const_def
        const_export COPYCATSHOUSE5F_SAKAKI

CopycatsHouse5F_Object:
        db $16 ; border block

        def_warp_events
        warp_event  7,  0, COPYCATS_HOUSE_4F, 2

        def_bg_events

        def_object_events
        object_event  4,  4, SPRITE_ROCKER, STAY, DOWN, TEXT_COPYCATSHOUSE5F_SAKAKI

        def_warps_to COPYCATS_HOUSE_5F
