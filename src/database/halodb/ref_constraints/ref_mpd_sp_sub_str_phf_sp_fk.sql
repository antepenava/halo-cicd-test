alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_str_phf_sp_fk
        foreign key ( mpd_sp_subs_str_phf_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"5e6fe7c65133f24cea9342832203bc0609da83c0","type":"REF_CONSTRAINT","name":"REF_MPD_SP_SUB_STR_PHF_SP_FK","schemaName":"HALODB","sxml":""}