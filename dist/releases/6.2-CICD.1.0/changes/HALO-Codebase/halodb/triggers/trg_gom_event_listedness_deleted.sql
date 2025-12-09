-- liquibase formatted sql
-- changeset HALODB:1764329802033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_event_listedness_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_event_listedness_deleted.sql:null:d3e687f12a6ed058460fb9ef2d55fa0ccf31c7b8:create

create or replace editionable trigger halodb.trg_gom_event_listedness_deleted before
    delete on halodb.gom_event_listedness
    for each row
begin
    insert into gom_event_listedness_delete_log (
        pk,
        gom_event_listedness_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_event_listedness_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_event_listedness_deleted enable;

