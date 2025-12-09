create or replace editionable trigger halodb.trg_gom_lv_update_special before
    update on halodb.gom_lv
    for each row
begin
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_update_special enable;


-- sqlcl_snapshot {"hash":"09d7199c720a6e1055c68ceda8ee503bf88ccd92","type":"TRIGGER","name":"TRG_GOM_LV_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}