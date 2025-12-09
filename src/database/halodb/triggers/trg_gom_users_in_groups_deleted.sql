create or replace editionable trigger halodb.trg_gom_users_in_groups_deleted before
    delete on halodb.gom_users_in_groups
    for each row
begin
    insert into gom_users_in_groups_delete_log (
        pk,
        gom_users_in_groups_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_users_in_groups_delete_log_pk.nextval,
               :old.users_in_groups_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_users_in_groups_deleted enable;


-- sqlcl_snapshot {"hash":"46ca6ce762fbc6e99d1e7fd91bf79874afd59811","type":"TRIGGER","name":"TRG_GOM_USERS_IN_GROUPS_DELETED","schemaName":"HALODB","sxml":""}