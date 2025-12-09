create or replace editionable trigger halodb.trg_gom_lv_metadata_last_modified before
    insert or update on halodb.gom_lv_metadata
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_lv_metadata_last_modified enable;


-- sqlcl_snapshot {"hash":"718bdc905400b6f4ed74ea605f46b8affc388bde","type":"TRIGGER","name":"TRG_GOM_LV_METADATA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}