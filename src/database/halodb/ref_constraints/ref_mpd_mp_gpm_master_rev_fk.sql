alter table halodb.mpd_mp
    add constraint ref_mpd_mp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"1edf043a6bca1ffb4ac91508b8e918b472110069","type":"REF_CONSTRAINT","name":"REF_MPD_MP_GPM_MASTER_REV_FK","schemaName":"HALODB","sxml":""}