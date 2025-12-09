-- liquibase formatted sql
-- changeset HALODB:1764329808397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_child_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_child_deleted.sql:null:bfdfc1d8babd9f2d19c8a9d25ff944847733555a:create

create or replace editionable trigger halodb.trg_gom_process_child_deleted before
    delete on halodb.gom_process_child
    for each row
begin
    insert into gom_process_child_delete_log (
        pk,
        gom_process_child_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_child_delete_log_pk.nextval,
               :old.child_unique_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_child_deleted enable;

