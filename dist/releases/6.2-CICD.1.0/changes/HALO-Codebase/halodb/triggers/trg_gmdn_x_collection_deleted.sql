-- liquibase formatted sql
-- changeset HALODB:1764329737078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_x_collection_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_x_collection_deleted.sql:null:c36e8a0fa4661760b7f7dd1e39fa8380880d0d95:create

create or replace editionable trigger halodb.trg_gmdn_x_collection_deleted before
    delete on halodb.gmdn_x_collection
    for each row
begin
    insert into gmdn_x_collection_delete_log (
        pk,
        gmdn_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_x_collection_delete_log_pk.nextval,
               :old.gmdn_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_x_collection_deleted enable;

