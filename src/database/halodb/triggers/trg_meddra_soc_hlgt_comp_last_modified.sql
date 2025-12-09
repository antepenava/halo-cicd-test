create or replace editionable trigger halodb.trg_meddra_soc_hlgt_comp_last_modified before
    insert or update on halodb.meddra_soc_hlgt_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_soc_hlgt_comp_last_modified enable;


-- sqlcl_snapshot {"hash":"9915fdd0b157cd7509b303923581844b7b3adf2c","type":"TRIGGER","name":"TRG_MEDDRA_SOC_HLGT_COMP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}