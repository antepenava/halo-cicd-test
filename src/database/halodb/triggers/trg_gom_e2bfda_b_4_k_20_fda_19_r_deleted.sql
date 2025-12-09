create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_deleted before
    delete on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
begin
    insert into gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        pk,
        gom_e2bfda_b_4_k_20_fda_19_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_deleted enable;


-- sqlcl_snapshot {"hash":"2a0d163f0e720bf2d9259f2e90a863c9f9db6bef","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_FDA_19_R_DELETED","schemaName":"HALODB","sxml":""}