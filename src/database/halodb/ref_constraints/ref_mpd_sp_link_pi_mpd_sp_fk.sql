alter table halodb.mpd_sp_link_pi
    add constraint ref_mpd_sp_link_pi_mpd_sp_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"015a2174e6320f7b05e97c022702d3e95c131b2e","type":"REF_CONSTRAINT","name":"REF_MPD_SP_LINK_PI_MPD_SP_FK","schemaName":"HALODB","sxml":""}