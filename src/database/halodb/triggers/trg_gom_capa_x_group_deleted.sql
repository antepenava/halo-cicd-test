create or replace editionable trigger halodb.trg_gom_capa_x_group_deleted before
    delete on halodb.gom_capa_x_group
    for each row
begin
    insert into gom_capa_x_group_delete_log (
        pk,
        gom_capa_x_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_capa_x_group_delete_log_pk.nextval,
               :old.cxg_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_capa_x_group_deleted enable;


-- sqlcl_snapshot {"hash":"c40e4a35b130736990f5d03eb64f34da9a2063ae","type":"TRIGGER","name":"TRG_GOM_CAPA_X_GROUP_DELETED","schemaName":"HALODB","sxml":""}