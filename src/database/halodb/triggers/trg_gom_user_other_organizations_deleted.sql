create or replace editionable trigger halodb.trg_gom_user_other_organizations_deleted before
    delete on halodb.gom_user_other_organizations
    for each row
begin
    insert into gom_user_other_organizations_delete_log (
        pk,
        gom_user_other_organizations_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_user_other_organizations_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_user_other_organizations_deleted enable;


-- sqlcl_snapshot {"hash":"9de6ffe0fec8c2e9e42a246b858ddd3d920519ac","type":"TRIGGER","name":"TRG_GOM_USER_OTHER_ORGANIZATIONS_DELETED","schemaName":"HALODB","sxml":""}