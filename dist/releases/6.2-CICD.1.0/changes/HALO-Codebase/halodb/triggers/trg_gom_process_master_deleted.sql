-- liquibase formatted sql
-- changeset HALODB:1764329809765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_deleted.sql:null:8a347770d11db163d49154e9c8b6300e03568d0e:create

create or replace editionable trigger halodb.trg_gom_process_master_deleted before
    delete on halodb.gom_process_master
    for each row
begin
    insert into gom_process_master_delete_log (
        pk,
        gom_process_master_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_delete_log_pk.nextval,
               :old.gom_process_master_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_deleted enable;

