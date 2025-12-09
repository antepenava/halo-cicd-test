alter table halodb.mpd_mp
    add constraint ref_mpd_mp_mpd_st_mfl_id_fk
        foreign key ( mpd_st_mfl_id )
            references halodb.mpd_st_mfl ( mpd_st_mfl_id )
        disable;


-- sqlcl_snapshot {"hash":"3d81a6e7e65a45397b847d9bf95cd4d0580aec83","type":"REF_CONSTRAINT","name":"REF_MPD_MP_MPD_ST_MFL_ID_FK","schemaName":"HALODB","sxml":""}