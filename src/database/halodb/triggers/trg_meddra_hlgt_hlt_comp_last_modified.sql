create or replace editionable trigger halodb.trg_meddra_hlgt_hlt_comp_last_modified before
    insert or update on halodb.meddra_hlgt_hlt_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlgt_hlt_comp_last_modified enable;


-- sqlcl_snapshot {"hash":"c37269baff05c8f95e32c8341408a2de84cbf14b","type":"TRIGGER","name":"TRG_MEDDRA_HLGT_HLT_COMP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}