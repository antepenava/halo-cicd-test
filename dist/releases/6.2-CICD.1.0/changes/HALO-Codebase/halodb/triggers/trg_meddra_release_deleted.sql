-- liquibase formatted sql
-- changeset HALODB:1764329831040 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_release_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_release_deleted.sql:null:838f4d8a2ed793b10b73185ab4022abbb4550ec0:create

create or replace editionable trigger halodb.trg_meddra_release_deleted before
    delete on halodb.meddra_release
    for each row
begin
    insert into meddra_release_delete_log (
        pk,
        meddra_release_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_release_delete_log_pk.nextval,
               :old.meddra_release_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_release_deleted enable;

