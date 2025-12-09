create or replace editionable trigger halodb.trg_gom_e2br3_g_k_7_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_7_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_7_r_last_modified enable;


-- sqlcl_snapshot {"hash":"0d03d415cf542392d05ab56a4116db858d81faea","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_7_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}