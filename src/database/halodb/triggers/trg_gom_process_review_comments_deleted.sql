create or replace editionable trigger halodb.trg_gom_process_review_comments_deleted before
    delete on halodb.gom_process_review_comments
    for each row
begin
    insert into gom_process_review_comments_delete_log (
        pk,
        gom_process_review_comments_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_review_comments_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_review_comments_deleted enable;


-- sqlcl_snapshot {"hash":"9750e503b5a3d91d74d182f2dcbfc3a3af4aba07","type":"TRIGGER","name":"TRG_GOM_PROCESS_REVIEW_COMMENTS_DELETED","schemaName":"HALODB","sxml":""}