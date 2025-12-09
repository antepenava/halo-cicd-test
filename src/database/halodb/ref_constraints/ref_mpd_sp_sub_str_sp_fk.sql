alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_str_sp_fk
        foreign key ( mpd_sp_subs_str_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"84d95e5d9babf553c1ea6ad2cb7478e983327eef","type":"REF_CONSTRAINT","name":"REF_MPD_SP_SUB_STR_SP_FK","schemaName":"HALODB","sxml":""}