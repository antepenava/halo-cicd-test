-- liquibase formatted sql
-- changeset HALODB:1764329829073 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_full_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_full_deleted.sql:null:602ea7c923f656fd851d77a9efa0124eeb222ffc:create

create or replace editionable trigger halodb.trg_meddra_full_deleted before
    delete on halodb.meddra_full
    for each row
begin
    insert into meddra_full_delete_log (
        pk,
        meddra_full_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_full_delete_log_pk.nextval,
               :old.meddra_full_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_full_deleted enable;

