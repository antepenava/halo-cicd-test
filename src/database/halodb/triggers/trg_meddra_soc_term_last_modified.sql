create or replace editionable trigger halodb.trg_meddra_soc_term_last_modified before
    insert or update on halodb.meddra_soc_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_soc_term_last_modified enable;


-- sqlcl_snapshot {"hash":"15d3a355f00975f2b70a230b06eca958e69193db","type":"TRIGGER","name":"TRG_MEDDRA_SOC_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}