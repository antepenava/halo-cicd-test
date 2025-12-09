create or replace editionable trigger halodb.trg_gom_users_deleted before
    delete on halodb.gom_users
    for each row
begin
    insert into gom_users_delete_log (
        pk,
        gom_users_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_users_delete_log_pk.nextval,
               :old.user_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_users_deleted enable;


-- sqlcl_snapshot {"hash":"6e02673e30592ade6c243a7c18b4f75c8c89af36","type":"TRIGGER","name":"TRG_GOM_USERS_DELETED","schemaName":"HALODB","sxml":""}