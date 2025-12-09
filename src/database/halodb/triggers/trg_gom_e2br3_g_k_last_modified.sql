create or replace editionable trigger halodb.trg_gom_e2br3_g_k_last_modified before
    insert or update on halodb.gom_e2br3_g_k
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_last_modified enable;


-- sqlcl_snapshot {"hash":"89b6a8cc7f0a1fe2da6d6cf69021ff32858322d2","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_LAST_MODIFIED","schemaName":"HALODB","sxml":""}