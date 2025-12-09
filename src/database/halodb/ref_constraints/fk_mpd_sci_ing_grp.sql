alter table halodb.mpd_pi
    add constraint fk_mpd_sci_ing_grp
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;


-- sqlcl_snapshot {"hash":"cd893d420bd29a59622badc8d9e862c00e902b5d","type":"REF_CONSTRAINT","name":"FK_MPD_SCI_ING_GRP","schemaName":"HALODB","sxml":""}