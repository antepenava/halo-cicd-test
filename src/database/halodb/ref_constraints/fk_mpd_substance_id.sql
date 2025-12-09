alter table halodb.mpd_pi
    add constraint fk_mpd_substance_id
        foreign key ( mpd_substance_id )
            references halodb.mpd_substance ( mpd_substance_id )
        disable;


-- sqlcl_snapshot {"hash":"421b7ca2a3e01d3ea4badb191f53aa733ba0eeeb","type":"REF_CONSTRAINT","name":"FK_MPD_SUBSTANCE_ID","schemaName":"HALODB","sxml":""}