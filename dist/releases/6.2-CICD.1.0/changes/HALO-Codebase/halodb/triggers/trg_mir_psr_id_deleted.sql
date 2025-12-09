-- liquibase formatted sql
-- changeset HALODB:1764329853718 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_id_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_id_deleted.sql:null:b802b235f3221838454775565ff86a93eaef9ef9:create

create or replace editionable trigger halodb.trg_mir_psr_id_deleted before
    delete on halodb.mir_psr_id
    for each row
begin
    insert into mir_psr_id_delete_log (
        pk,
        mir_psr_id_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_id_delete_log_pk.nextval,
               :old.mir_psr_id_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_id_deleted enable;

