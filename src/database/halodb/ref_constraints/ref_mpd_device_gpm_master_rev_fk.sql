alter table halodb.mpd_device
    add constraint ref_mpd_device_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"081790ce9d6feb8f1423b88ee1ee5a849f2a6a97","type":"REF_CONSTRAINT","name":"REF_MPD_DEVICE_GPM_MASTER_REV_FK","schemaName":"HALODB","sxml":""}