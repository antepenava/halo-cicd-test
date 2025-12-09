-- liquibase formatted sql
-- changeset HALODB:1764329881235 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_term_level_x_collection_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_term_level_x_collection_deleted.sql:null:a56c889853e776b5d2dfd018568362fd9189cc97:create

create or replace editionable trigger halodb.trg_term_level_x_collection_deleted before
    delete on halodb.term_level_x_collection
    for each row
begin
    insert into term_level_x_collection_delete_log (
        pk,
        term_level_x_collection_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_term_level_x_collection_delete_log_pk.nextval,
               :old.term_level_x_collection_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_term_level_x_collection_deleted enable;

