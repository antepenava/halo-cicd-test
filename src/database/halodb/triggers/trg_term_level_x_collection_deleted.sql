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


-- sqlcl_snapshot {"hash":"5e1f01bbcd7c34b6098f683a77d570bdfe4fcc3a","type":"TRIGGER","name":"TRG_TERM_LEVEL_X_COLLECTION_DELETED","schemaName":"HALODB","sxml":""}