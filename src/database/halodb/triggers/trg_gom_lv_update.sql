create or replace editionable trigger halodb.trg_gom_lv_update before
    insert or update on halodb.gom_lv
    for each row
begin
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_update enable;


-- sqlcl_snapshot {"hash":"cfcaaf50a9960c1d438b5dbf60abc7b0816bf2b9","type":"TRIGGER","name":"TRG_GOM_LV_UPDATE","schemaName":"HALODB","sxml":""}