create or replace editionable trigger halodb.trg_gom_e2br3_g_k_deleted before
    delete on halodb.gom_e2br3_g_k
    for each row
begin
    insert into gom_e2br3_g_k_delete_log (
        pk,
        gom_e2br3_g_k_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_deleted enable;


-- sqlcl_snapshot {"hash":"0aac2ebb941d1257b89273ba86e4c9804703439a","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_DELETED","schemaName":"HALODB","sxml":""}