-- liquibase formatted sql
-- changeset HALODB:1764329878939 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_batch_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_batch_deleted.sql:null:c003cbb477b7a94eb7cc5c819da4b1d114ba3066:create

create or replace editionable trigger halodb.trg_psr_batch_deleted before
    delete on halodb.psr_batch
    for each row
begin
    insert into psr_batch_delete_log (
        pk,
        psr_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_psr_batch_delete_log_pk.nextval,
               :old.psr_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_psr_batch_deleted enable;

