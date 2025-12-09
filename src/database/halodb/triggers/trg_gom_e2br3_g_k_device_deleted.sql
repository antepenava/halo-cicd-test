create or replace editionable trigger halodb.trg_gom_e2br3_g_k_device_deleted before
    delete on halodb.gom_e2br3_g_k_device
    for each row
begin
    insert into gom_e2br3_g_k_device_delete_log (
        pk,
        gom_e2br3_g_k_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_device_delete_log_pk.nextval,
               :old.gom_e2br3_g_k_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_device_deleted enable;


-- sqlcl_snapshot {"hash":"ad9677680b16a9e1fe9bdc1fab158e00f371f955","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_DEVICE_DELETED","schemaName":"HALODB","sxml":""}