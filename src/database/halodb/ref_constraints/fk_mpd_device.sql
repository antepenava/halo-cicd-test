alter table halodb.mpd_pi
    add constraint fk_mpd_device
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;


-- sqlcl_snapshot {"hash":"1d6c8768cc12b9785c1b558aceab8111d55cf422","type":"REF_CONSTRAINT","name":"FK_MPD_DEVICE","schemaName":"HALODB","sxml":""}