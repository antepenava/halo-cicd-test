-- liquibase formatted sql
-- changeset HALODB:1764329873216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_pi_link_device_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_pi_link_device_deleted.sql:null:c6f0cd3e62f0738c26e38883e392ef26f353cd71:create

create or replace editionable trigger halodb.trg_mpd_pi_link_device_deleted before
    delete on halodb.mpd_pi_link_device
    for each row
begin
    insert into mpd_pi_link_device_delete_log (
        pk,
        mpd_pi_link_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_pi_link_device_delete_log_pk.nextval,
               :old.mpd_pi_link_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_pi_link_device_deleted enable;

