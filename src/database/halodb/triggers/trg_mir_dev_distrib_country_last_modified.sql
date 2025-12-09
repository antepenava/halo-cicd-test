create or replace editionable trigger halodb.trg_mir_dev_distrib_country_last_modified before
    insert or update on halodb.mir_dev_distrib_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_distrib_country_last_modified enable;


-- sqlcl_snapshot {"hash":"bf14fbe7a3dbf2abdf676bf9926fb0fda327daa7","type":"TRIGGER","name":"TRG_MIR_DEV_DISTRIB_COUNTRY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}