create or replace editionable trigger halodb.trg_gom_dev_distrib_country_last_modified before
    insert or update on halodb.gom_dev_distrib_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_distrib_country_last_modified enable;


-- sqlcl_snapshot {"hash":"46efeb09abb562e58173e069a8b55d2240d4a27f","type":"TRIGGER","name":"TRG_GOM_DEV_DISTRIB_COUNTRY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}