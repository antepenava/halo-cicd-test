create or replace editionable trigger halodb.trg_meddra_smq_llt_changes_last_modified before
    insert or update on halodb.meddra_smq_llt_changes
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_llt_changes_last_modified enable;


-- sqlcl_snapshot {"hash":"df241024abc3a1e31973b3b45fa59c0833353211","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_LLT_CHANGES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}