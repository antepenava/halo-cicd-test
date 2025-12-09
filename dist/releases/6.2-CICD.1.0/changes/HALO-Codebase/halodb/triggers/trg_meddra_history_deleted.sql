-- liquibase formatted sql
-- changeset HALODB:1764329829432 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_history_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_history_deleted.sql:null:ac152dff846f5b284d6299d2d6414087db493ebf:create

create or replace editionable trigger halodb.trg_meddra_history_deleted before
    delete on halodb.meddra_history
    for each row
begin
    insert into meddra_history_delete_log (
        pk,
        meddra_history_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_history_delete_log_pk.nextval,
               :old.meddra_history_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_history_deleted enable;

