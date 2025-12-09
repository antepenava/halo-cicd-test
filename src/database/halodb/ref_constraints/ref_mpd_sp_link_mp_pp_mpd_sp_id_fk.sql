alter table halodb.mpd_sp_link_mp_pp
    add constraint ref_mpd_sp_link_mp_pp_mpd_sp_id_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"b0ad98e1a202618bb5ebd5b26b8495ccec99cf75","type":"REF_CONSTRAINT","name":"REF_MPD_SP_LINK_MP_PP_MPD_SP_ID_FK","schemaName":"HALODB","sxml":""}