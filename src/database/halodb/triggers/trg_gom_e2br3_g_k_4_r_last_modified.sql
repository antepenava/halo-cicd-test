create or replace editionable trigger halodb.trg_gom_e2br3_g_k_4_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_4_r_last_modified enable;


-- sqlcl_snapshot {"hash":"642215656804803f0e05bb4d10b0f556443274a8","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_4_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}