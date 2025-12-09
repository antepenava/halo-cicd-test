-- liquibase formatted sql
-- changeset HALODB:1764329831667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_list_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_list_deleted.sql:null:5da06cb9a769e7761e6739de6eb06c1886a8e068:create

create or replace editionable trigger halodb.trg_meddra_smq_list_deleted before
    delete on halodb.meddra_smq_list
    for each row
begin
    insert into meddra_smq_list_delete_log (
        pk,
        meddra_smq_list_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_list_delete_log_pk.nextval,
               :old.meddra_smq_list_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_list_deleted enable;

