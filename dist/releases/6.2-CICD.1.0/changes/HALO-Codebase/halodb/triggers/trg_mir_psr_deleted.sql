-- liquibase formatted sql
-- changeset HALODB:1764329853421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_deleted.sql:null:92fda6ce6f7ce68d70ea3946bc488777d73e725e:create

create or replace editionable trigger halodb.trg_mir_psr_deleted before
    delete on halodb.mir_psr
    for each row
begin
    insert into mir_psr_delete_log (
        pk,
        mir_psr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_delete_log_pk.nextval,
               :old.mir_psr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_deleted enable;

