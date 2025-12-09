-- liquibase formatted sql
-- changeset HALODB:1764329833008 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_x_collection_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_x_collection_deleted.sql:null:0a52addd96d3bdcf1043a2ec8d233eeb21069667:create

create or replace editionable trigger halodb.trg_meddra_x_collection_deleted before
    delete on halodb.meddra_x_collection
    for each row
begin
    insert into meddra_x_collection_delete_log (
        pk,
        collection_id,
        collection_revision,
        meddra_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_x_collection_delete_log_pk.nextval,
               :old.collection_id,
               :old.collection_revision,
               :old.meddra_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_x_collection_deleted enable;

