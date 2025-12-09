alter table halodb.mpd_device_devid
    add constraint ref_mpd_device_devid_mpd_device_fk
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;


-- sqlcl_snapshot {"hash":"702a621e6bb963ae39d999aa9e7b28926629a480","type":"REF_CONSTRAINT","name":"REF_MPD_DEVICE_DEVID_MPD_DEVICE_FK","schemaName":"HALODB","sxml":""}