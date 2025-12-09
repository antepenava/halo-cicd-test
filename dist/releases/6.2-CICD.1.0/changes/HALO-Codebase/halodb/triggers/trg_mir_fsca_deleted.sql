-- liquibase formatted sql
-- changeset HALODB:1764329845973 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_fsca_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_fsca_deleted.sql:null:57c0abf3f52c76c3d8891088e538e3af64c04c8c:create

create or replace editionable trigger halodb.trg_mir_fsca_deleted before
    delete on halodb.mir_fsca
    for each row
begin
    insert into mir_fsca_delete_log (
        pk,
        mir_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_fsca_delete_log_pk.nextval,
               :old.mir_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_fsca_deleted enable;

