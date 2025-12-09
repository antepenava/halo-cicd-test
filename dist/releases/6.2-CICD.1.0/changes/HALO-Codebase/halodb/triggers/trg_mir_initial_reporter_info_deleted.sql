-- liquibase formatted sql
-- changeset HALODB:1764329847493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_initial_reporter_info_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_initial_reporter_info_deleted.sql:null:f75ded25b4c9ad79dfdf097bce1dae84e02d339e:create

create or replace editionable trigger halodb.trg_mir_initial_reporter_info_deleted before
    delete on halodb.mir_initial_reporter_info
    for each row
begin
    insert into mir_initial_reporter_info_delete_log (
        pk,
        mir_initial_reporter_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_initial_reporter_info_delete_log_pk.nextval,
               :old.mir_initial_reporter_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_initial_reporter_info_deleted enable;

