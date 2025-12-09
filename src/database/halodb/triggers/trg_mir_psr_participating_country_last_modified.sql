create or replace editionable trigger halodb.trg_mir_psr_participating_country_last_modified before
    insert or update on halodb.mir_psr_participating_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_participating_country_last_modified enable;


-- sqlcl_snapshot {"hash":"83c5532c9978b4e636b50aa5b564c06e4a07eee3","type":"TRIGGER","name":"TRG_MIR_PSR_PARTICIPATING_COUNTRY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}