create or replace editionable trigger halodb.trg_meddra_hlt_pref_comp_last_modified before
    insert or update on halodb.meddra_hlt_pref_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlt_pref_comp_last_modified enable;


-- sqlcl_snapshot {"hash":"2d384043504c8f24deb382ea40483810e2a9fe14","type":"TRIGGER","name":"TRG_MEDDRA_HLT_PREF_COMP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}