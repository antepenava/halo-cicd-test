create or replace editionable trigger halodb.trg_meddra_smq_pt_changes_last_modified before
    insert or update on halodb.meddra_smq_pt_changes
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_pt_changes_last_modified enable;


-- sqlcl_snapshot {"hash":"c1c16b6e90f6bc5350d856fb526c3fb49f33cf6d","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_PT_CHANGES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}