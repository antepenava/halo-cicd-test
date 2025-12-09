alter table halodb.mpd_sp_ing
    add constraint ref_mpd_sp_ing_mpd_sp_id_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"95f78ef15c390ed805f8bd20501c6082f2ce5480","type":"REF_CONSTRAINT","name":"REF_MPD_SP_ING_MPD_SP_ID_FK","schemaName":"HALODB","sxml":""}