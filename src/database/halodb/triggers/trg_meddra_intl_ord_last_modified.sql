create or replace editionable trigger halodb.trg_meddra_intl_ord_last_modified before
    insert or update on halodb.meddra_intl_ord
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_intl_ord_last_modified enable;


-- sqlcl_snapshot {"hash":"0d004044342e6741398f2384d709a8f5b86c99a7","type":"TRIGGER","name":"TRG_MEDDRA_INTL_ORD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}