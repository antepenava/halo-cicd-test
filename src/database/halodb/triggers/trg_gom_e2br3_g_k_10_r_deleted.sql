create or replace editionable trigger halodb.trg_gom_e2br3_g_k_10_r_deleted before
    delete on halodb.gom_e2br3_g_k_10_r
    for each row
begin
    insert into gom_e2br3_g_k_10_r_delete_log (
        pk,
        gom_e2br3_g_k_10_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_10_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_10_r_deleted enable;


-- sqlcl_snapshot {"hash":"fe243db41ee1f691799ca7791fa5510a8962d35a","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_10_R_DELETED","schemaName":"HALODB","sxml":""}