create or replace editionable trigger halodb.trg_meddra_hlgt_pref_term_last_modified before
    insert or update on halodb.meddra_hlgt_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlgt_pref_term_last_modified enable;


-- sqlcl_snapshot {"hash":"6c42b04c1bf3518c788eb86f9e5b530b85001647","type":"TRIGGER","name":"TRG_MEDDRA_HLGT_PREF_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}