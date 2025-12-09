alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_sp_fk
        foreign key ( mpd_sp_subs_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;


-- sqlcl_snapshot {"hash":"ab47b522554cfc2caa43c9bf9263d1a40d39f893","type":"REF_CONSTRAINT","name":"REF_MPD_SP_SUB_SP_FK","schemaName":"HALODB","sxml":""}