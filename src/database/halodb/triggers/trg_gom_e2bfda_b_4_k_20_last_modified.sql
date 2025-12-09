create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_last_modified before
    insert or update on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_last_modified enable;


-- sqlcl_snapshot {"hash":"5a383fd650ed8f25e1f990234f7b67653deb623d","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_LAST_MODIFIED","schemaName":"HALODB","sxml":""}