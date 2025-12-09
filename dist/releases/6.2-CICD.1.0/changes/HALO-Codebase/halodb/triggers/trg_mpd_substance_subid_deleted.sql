-- liquibase formatted sql
-- changeset HALODB:1764329877629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_subid_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_subid_deleted.sql:null:aebba8b523fd03426be45d2cac1e9f17f347686d:create

create or replace editionable trigger halodb.trg_mpd_substance_subid_deleted before
    delete on halodb.mpd_substance_subid
    for each row
begin
    insert into mpd_substance_subid_delete_log (
        pk,
        mpd_substance_subid_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_subid_delete_log_pk.nextval,
               :old.mpd_substance_subid_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_subid_deleted enable;

