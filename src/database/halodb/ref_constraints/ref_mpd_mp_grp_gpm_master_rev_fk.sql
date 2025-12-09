alter table halodb.mpd_mp_group
    add constraint ref_mpd_mp_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"69f8046a071b92eb91d4d796f3fe18acbddd98d1","type":"REF_CONSTRAINT","name":"REF_MPD_MP_GRP_GPM_MASTER_REV_FK","schemaName":"HALODB","sxml":""}