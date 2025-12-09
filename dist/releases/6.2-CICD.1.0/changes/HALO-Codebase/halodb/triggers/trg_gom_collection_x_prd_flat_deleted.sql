-- liquibase formatted sql
-- changeset HALODB:1764329742963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_collection_x_prd_flat_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_collection_x_prd_flat_deleted.sql:null:bc44e3e84cfdf405ea37a4f9337c4b80680b8dcc:create

create or replace editionable trigger halodb.trg_gom_collection_x_prd_flat_deleted before
    delete on halodb.gom_collection_x_prd_flat
    for each row
begin
    insert into gom_collection_x_prd_flat_delete_log (
        pk,
        gom_collection_x_prd_flat_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_collection_x_prd_flat_delete_log_pk.nextval,
               :old.gom_collection_x_prd_flat_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_collection_x_prd_flat_deleted enable;

