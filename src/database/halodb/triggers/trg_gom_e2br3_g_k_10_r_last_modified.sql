create or replace editionable trigger halodb.trg_gom_e2br3_g_k_10_r_last_modified before
    insert or update on halodb.gom_e2br3_g_k_10_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_10_r_last_modified enable;


-- sqlcl_snapshot {"hash":"8bf77e65a73ea2fbd19f845b3905478f05bc57a5","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_10_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}