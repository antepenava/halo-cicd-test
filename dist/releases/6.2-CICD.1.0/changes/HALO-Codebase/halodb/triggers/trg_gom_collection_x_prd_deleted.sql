-- liquibase formatted sql
-- changeset HALODB:1764329742375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_collection_x_prd_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_collection_x_prd_deleted.sql:null:57dfa636b40209fa92cf1d3ee01b430a22d5681a:create

create or replace editionable trigger halodb.trg_gom_collection_x_prd_deleted before
    delete on halodb.gom_collection_x_prd
    for each row
begin
    insert into gom_collection_x_prd_delete_log (
        pk,
        gom_collection_x_prd_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_collection_x_prd_delete_log_pk.nextval,
               :old.gom_collection_x_prd_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_collection_x_prd_deleted enable;

