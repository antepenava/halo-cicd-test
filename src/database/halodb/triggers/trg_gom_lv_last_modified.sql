create or replace editionable trigger halodb.trg_gom_lv_last_modified before
    insert or update on halodb.gom_lv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_lv_last_modified enable;


-- sqlcl_snapshot {"hash":"d9eb0592177eb530d22afa9a8427d7760a7a3983","type":"TRIGGER","name":"TRG_GOM_LV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}