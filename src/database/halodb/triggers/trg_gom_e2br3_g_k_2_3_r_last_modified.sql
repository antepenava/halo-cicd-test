create or replace editionable trigger halodb.trg_gom_e2br3_g_k_2_3_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_2_3_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_2_3_r_last_modified enable;


-- sqlcl_snapshot {"hash":"d2bd036bdca04b3c829e381db4b29cf2c7db9c44","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_2_3_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}