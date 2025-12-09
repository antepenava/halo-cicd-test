-- liquibase formatted sql
-- changeset HALODB:1764329636655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_msg_result_msg_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_msg_result_msg_fk.sql:null:cbc77eb8b192020493f1c461d5d0b9dc4712ea23:create

alter table halodb.mpd_message_result
    add constraint ref_mpd_msg_result_msg_fk
        foreign key ( mpd_message_id )
            references halodb.mpd_message ( mpd_message_id )
        enable;

