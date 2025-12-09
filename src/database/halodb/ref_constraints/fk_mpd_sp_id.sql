alter table halodb.mpd_pi
    add constraint fk_mpd_sp_id
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"49489d70bc96a8e0bd8f610c82f5ab166cd5fd25","type":"REF_CONSTRAINT","name":"FK_MPD_SP_ID","schemaName":"HALODB","sxml":""}