-- liquibase formatted sql
-- changeset HALODB:1764329804102 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_metadata_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_metadata_deleted.sql:null:1b38b3a6f3305a33601032dedaba4fbe2b815135:create

create or replace editionable trigger halodb.trg_gom_lv_metadata_deleted before
    delete on halodb.gom_lv_metadata
    for each row
begin
    insert into gom_lv_metadata_delete_log (
        pk,
        gom_lv_metadata_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_lv_metadata_delete_log_pk.nextval,
               :old.gom_lv_metadata_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_lv_metadata_deleted enable;

