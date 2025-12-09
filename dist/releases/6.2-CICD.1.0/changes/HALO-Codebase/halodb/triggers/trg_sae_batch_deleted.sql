-- liquibase formatted sql
-- changeset HALODB:1764329880403 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_sae_batch_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_sae_batch_deleted.sql:null:adbbfd838faa59e060771fc53ec8ca7369732bbc:create

create or replace editionable trigger halodb.trg_sae_batch_deleted before
    delete on halodb.sae_batch
    for each row
begin
    insert into sae_batch_delete_log (
        pk,
        sae_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_sae_batch_delete_log_pk.nextval,
               :old.sae_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_sae_batch_deleted enable;

