alter table halodb.mpd_sp
    add constraint ref_mpd_pi_fk
        foreign key ( mpd_pi_id )
            references halodb.mpd_pi ( mpd_pi_id )
        enable;


-- sqlcl_snapshot {"hash":"a266218d469a5dbd1947f7a410023cd3c11451d0","type":"REF_CONSTRAINT","name":"REF_MPD_PI_FK","schemaName":"HALODB","sxml":""}