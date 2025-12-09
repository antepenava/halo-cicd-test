create or replace editionable trigger halodb.trg_meddra_pref_term_last_modified before
    insert or update on halodb.meddra_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_pref_term_last_modified enable;


-- sqlcl_snapshot {"hash":"454f7b03fcf80a91fb74627db38b53edf9d4720a","type":"TRIGGER","name":"TRG_MEDDRA_PREF_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}