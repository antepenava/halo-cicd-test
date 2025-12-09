-- liquibase formatted sql
-- changeset HALODB:1764329831226 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_config_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_config_deleted.sql:null:32a935c8904130d8c3eabfc1e078a8865ffa28ce:create

create or replace editionable trigger halodb.trg_meddra_smq_config_deleted before
    delete on halodb.meddra_smq_config
    for each row
begin
    insert into meddra_smq_config_delete_log (
        pk,
        meddra_smq_config_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_config_delete_log_pk.nextval,
               :old.meddra_smq_config_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_config_deleted enable;

