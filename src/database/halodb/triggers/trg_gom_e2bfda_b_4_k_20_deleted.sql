create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_deleted before
    delete on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    insert into gom_e2bfda_b_4_k_20_delete_log (
        pk,
        gom_e2bfda_b_4_k_20_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2bfda_b_4_k_20_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_deleted enable;


-- sqlcl_snapshot {"hash":"0f0803b971d30d0b5da04e9c2c15f17327c2241b","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_DELETED","schemaName":"HALODB","sxml":""}