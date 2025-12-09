alter table halodb.mpd_message_result
    add constraint ref_mpd_msg_result_msg_fk
        foreign key ( mpd_message_id )
            references halodb.mpd_message ( mpd_message_id )
        enable;


-- sqlcl_snapshot {"hash":"cbc77eb8b192020493f1c461d5d0b9dc4712ea23","type":"REF_CONSTRAINT","name":"REF_MPD_MSG_RESULT_MSG_FK","schemaName":"HALODB","sxml":""}