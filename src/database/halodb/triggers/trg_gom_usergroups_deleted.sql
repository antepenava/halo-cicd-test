create or replace editionable trigger halodb.trg_gom_usergroups_deleted before
    delete on halodb.gom_usergroups
    for each row
begin
    insert into gom_usergroups_delete_log (
        pk,
        gom_usergroups_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_usergroups_delete_log_pk.nextval,
               :old.usergroup_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_usergroups_deleted enable;


-- sqlcl_snapshot {"hash":"af1d8979e738b3fcee5fe864355ec2e58f51cb60","type":"TRIGGER","name":"TRG_GOM_USERGROUPS_DELETED","schemaName":"HALODB","sxml":""}