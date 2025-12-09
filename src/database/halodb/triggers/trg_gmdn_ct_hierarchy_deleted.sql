create or replace editionable trigger halodb.trg_gmdn_ct_hierarchy_deleted before
    delete on halodb.gmdn_ct_hierarchy
    for each row
begin
    insert into gmdn_ct_hierarchy_delete_log (
        pk,
        gmdn_ct_hierarchy_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_hierarchy_delete_log_pk.nextval,
               :old.gmdn_ct_hierarchy_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_hierarchy_deleted enable;


-- sqlcl_snapshot {"hash":"d13b3bb3de777fe740993fe96eddfda45aa7b94f","type":"TRIGGER","name":"TRG_GMDN_CT_HIERARCHY_DELETED","schemaName":"HALODB","sxml":""}