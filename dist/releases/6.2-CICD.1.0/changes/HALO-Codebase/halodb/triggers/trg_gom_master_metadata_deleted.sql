-- liquibase formatted sql
-- changeset HALODB:1764329805083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_metadata_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_metadata_deleted.sql:null:0d530af8a459b9e5a5745d3e7376f333725362d2:create

create or replace editionable trigger halodb.trg_gom_master_metadata_deleted before
    delete on halodb.gom_master_metadata
    for each row
begin
    insert into gom_master_metadata_delete_log (
        pk,
        gom_master_metadata_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_master_metadata_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_master_metadata_deleted enable;

