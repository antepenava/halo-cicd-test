alter table halodb.mpd_sci_ing_grp
    add constraint ref_mpd_sci_ing_grp_mpd_sp_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"02d7215f4b2fa9157a62ef9a83f053cccffb1c6c","type":"REF_CONSTRAINT","name":"REF_MPD_SCI_ING_GRP_MPD_SP_FK","schemaName":"HALODB","sxml":""}