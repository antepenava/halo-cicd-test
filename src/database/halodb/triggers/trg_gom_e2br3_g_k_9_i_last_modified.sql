create or replace editionable trigger halodb.trg_gom_e2br3_g_k_9_i_last_modified before
    insert or update on halodb.gom_e2br3_g_k_9_i
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_9_i_last_modified enable;


-- sqlcl_snapshot {"hash":"98fa64084a14a1e05d6df74ebad11340b4399f4d","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_9_I_LAST_MODIFIED","schemaName":"HALODB","sxml":""}