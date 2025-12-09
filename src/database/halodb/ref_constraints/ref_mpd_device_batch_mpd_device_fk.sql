alter table halodb.mpd_device_batch
    add constraint ref_mpd_device_batch_mpd_device_fk
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;


-- sqlcl_snapshot {"hash":"49aeb4e2f2c62eeb6e8622f8ba511e7faa8381a5","type":"REF_CONSTRAINT","name":"REF_MPD_DEVICE_BATCH_MPD_DEVICE_FK","schemaName":"HALODB","sxml":""}