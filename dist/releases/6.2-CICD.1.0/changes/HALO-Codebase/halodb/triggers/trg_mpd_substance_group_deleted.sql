-- liquibase formatted sql
-- changeset HALODB:1764329876830 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_group_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_group_deleted.sql:null:5ff93f0086b36d7617c4ecccc2bf638ffeaf8589:create

create or replace editionable trigger halodb.trg_mpd_substance_group_deleted before
    delete on halodb.mpd_substance_group
    for each row
begin
    insert into mpd_substance_group_delete_log (
        pk,
        mpd_substance_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_group_delete_log_pk.nextval,
               :old.mpd_substance_group_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_group_deleted enable;

