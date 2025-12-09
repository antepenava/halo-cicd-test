alter table halodb.mpd_pi
    add constraint fk_mpd_st_source_id
        foreign key ( mpd_st_source_id )
            references halodb.mpd_st_source ( mpd_st_source_id )
        disable;


-- sqlcl_snapshot {"hash":"db3e458de2a81a5f960b67679ed569dc22d11ebe","type":"REF_CONSTRAINT","name":"FK_MPD_ST_SOURCE_ID","schemaName":"HALODB","sxml":""}