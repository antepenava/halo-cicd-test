-- liquibase formatted sql
-- changeset HALODB:1764329736222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_collection_x_collection_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_collection_x_collection_deleted.sql:null:53435014665c6dab21336849e78cc9971310b124:create

create or replace editionable trigger halodb.trg_gmdn_collection_x_collection_deleted before
    delete on halodb.gmdn_collection_x_collection
    for each row
begin
    insert into gmdn_collection_x_collection_delete_log (
        pk,
        gmdn_collection_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_collection_x_collection_delete_log_pk.nextval,
               :old.gmdn_collection_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_collection_x_collection_deleted enable;

