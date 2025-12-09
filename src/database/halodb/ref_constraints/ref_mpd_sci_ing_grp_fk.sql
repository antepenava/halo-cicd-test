alter table halodb.mpd_sp
    add constraint ref_mpd_sci_ing_grp_fk
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;


-- sqlcl_snapshot {"hash":"63273157a7c5347728d3905b4c8c63d2e560629d","type":"REF_CONSTRAINT","name":"REF_MPD_SCI_ING_GRP_FK","schemaName":"HALODB","sxml":""}