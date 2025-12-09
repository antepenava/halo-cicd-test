alter table halodb.mpd_mp_pp_roa
    add constraint ref_mpd_mp_pp_roa_mpd_st_admin_route_id_fk
        foreign key ( mpd_st_admin_route_id )
            references halodb.mpd_st_admin_route ( mpd_st_admin_route_id )
        enable;


-- sqlcl_snapshot {"hash":"d0c868a35e57b2b9d8c22b14933fa68cf56b21a5","type":"REF_CONSTRAINT","name":"REF_MPD_MP_PP_ROA_MPD_ST_ADMIN_ROUTE_ID_FK","schemaName":"HALODB","sxml":""}