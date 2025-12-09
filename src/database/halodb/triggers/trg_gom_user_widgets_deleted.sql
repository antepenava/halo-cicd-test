create or replace editionable trigger halodb.trg_gom_user_widgets_deleted before
    delete on halodb.gom_user_widgets
    for each row
begin
    insert into gom_user_widgets_delete_log (
        pk,
        gom_user_widgets_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_user_widgets_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_user_widgets_deleted enable;


-- sqlcl_snapshot {"hash":"8591c281365568129704ae86b73a6cf4d80d7417","type":"TRIGGER","name":"TRG_GOM_USER_WIDGETS_DELETED","schemaName":"HALODB","sxml":""}