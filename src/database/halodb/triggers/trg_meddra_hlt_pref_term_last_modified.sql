create or replace editionable trigger halodb.trg_meddra_hlt_pref_term_last_modified before
    insert or update on halodb.meddra_hlt_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlt_pref_term_last_modified enable;


-- sqlcl_snapshot {"hash":"4e5f3e57f9c81f6fefefd808b733d84564e1a51b","type":"TRIGGER","name":"TRG_MEDDRA_HLT_PREF_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}