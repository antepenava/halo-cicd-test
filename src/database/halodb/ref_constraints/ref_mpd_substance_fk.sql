alter table halodb.mpd_sp
    add constraint ref_mpd_substance_fk
        foreign key ( mpd_substance_id )
            references halodb.mpd_substance ( mpd_substance_id )
        disable;


-- sqlcl_snapshot {"hash":"bd5cc87f1cd69fb6780916d3768aa93b702245ea","type":"REF_CONSTRAINT","name":"REF_MPD_SUBSTANCE_FK","schemaName":"HALODB","sxml":""}