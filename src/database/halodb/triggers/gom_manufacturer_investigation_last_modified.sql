create or replace editionable trigger halodb.gom_manufacturer_investigation_last_modified before
    insert or update on halodb.gom_dev_mfr_inv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.gom_manufacturer_investigation_last_modified enable;


-- sqlcl_snapshot {"hash":"931b447abc204618139100ff5fb56e43f0637198","type":"TRIGGER","name":"GOM_MANUFACTURER_INVESTIGATION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}