create or replace editionable trigger halodb.trg_meddra_smq_x_pt_last_modified before
    insert or update on halodb.meddra_smq_x_pt
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_x_pt_last_modified enable;


-- sqlcl_snapshot {"hash":"34a9fe0579a5bcbe408dd5b028ef96470b19e795","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_X_PT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}