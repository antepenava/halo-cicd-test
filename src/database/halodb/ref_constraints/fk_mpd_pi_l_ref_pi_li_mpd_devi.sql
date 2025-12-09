alter table halodb.mpd_pi_link_device
    add constraint fk_mpd_pi_l_ref_pi_li_mpd_devi
        foreign key ( mpd_device_id )
            references halodb.mpd_device ( mpd_device_id )
        enable;


-- sqlcl_snapshot {"hash":"542015cf27f42a36c6a3db117bbb36236e7d5c49","type":"REF_CONSTRAINT","name":"FK_MPD_PI_L_REF_PI_LI_MPD_DEVI","schemaName":"HALODB","sxml":""}