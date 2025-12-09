alter table halodb.mpd_sci_ing_grp
    add constraint ref_mpd_sci_ing_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"43961d53befbcdcea5c159845f0b8b738e435185","type":"REF_CONSTRAINT","name":"REF_MPD_SCI_ING_GRP_GPM_MASTER_REV_FK","schemaName":"HALODB","sxml":""}