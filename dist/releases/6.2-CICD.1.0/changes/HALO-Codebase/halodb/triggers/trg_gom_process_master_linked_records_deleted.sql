-- liquibase formatted sql
-- changeset HALODB:1764329810619 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_linked_records_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_linked_records_deleted.sql:null:6b7fb5b922b767ca0a79e5c9785a30c381e8dc78:create

create or replace editionable trigger halodb.trg_gom_process_master_linked_records_deleted before
    delete on halodb.gom_process_master_linked_records
    for each row
begin
    insert into gom_process_master_linked_records_delete_log (
        pk,
        gom_process_master_linked_records_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_linked_records_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_linked_records_deleted enable;

