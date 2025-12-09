alter table halodb.mpd_substance_group
    add constraint ref_mpd_sub_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"0aba12b185973edf98a21259dfe34eabd0d0e405","type":"REF_CONSTRAINT","name":"REF_MPD_SUB_GRP_GPM_MASTER_REV_FK","schemaName":"HALODB","sxml":""}