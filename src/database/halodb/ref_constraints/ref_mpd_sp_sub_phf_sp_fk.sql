alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_phf_sp_fk
        foreign key ( mpd_sp_subs_phf_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"0ec506d4812516959ea0a5eda5048e7dc8258fd5","type":"REF_CONSTRAINT","name":"REF_MPD_SP_SUB_PHF_SP_FK","schemaName":"HALODB","sxml":""}