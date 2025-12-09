-- liquibase formatted sql
-- changeset HALODB:1764329813338 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_review_comments_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_review_comments_deleted.sql:null:1d34dd339a4a833ef082e3ea2718ac57f069fdcc:create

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

