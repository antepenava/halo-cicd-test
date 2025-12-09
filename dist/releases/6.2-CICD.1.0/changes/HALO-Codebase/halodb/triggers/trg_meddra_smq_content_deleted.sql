-- liquibase formatted sql
-- changeset HALODB:1764329831410 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_content_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_content_deleted.sql:null:17b041a5fb7204fbdde9eaff1f0051252bf92593:create

create or replace editionable trigger halodb.trg_meddra_smq_content_deleted before
    delete on halodb.meddra_smq_content
    for each row
begin
    insert into meddra_smq_content_delete_log (
        pk,
        meddra_smq_content_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_content_delete_log_pk.nextval,
               :old.meddra_smq_content_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_content_deleted enable;

