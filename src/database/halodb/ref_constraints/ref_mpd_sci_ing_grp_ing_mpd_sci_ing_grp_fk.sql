alter table halodb.mpd_sci_ing_grp_ing
    add constraint ref_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_fk
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;


-- sqlcl_snapshot {"hash":"2b29bc5a622a55789b6774ca7aa83d5bea828ba4","type":"REF_CONSTRAINT","name":"REF_MPD_SCI_ING_GRP_ING_MPD_SCI_ING_GRP_FK","schemaName":"HALODB","sxml":""}