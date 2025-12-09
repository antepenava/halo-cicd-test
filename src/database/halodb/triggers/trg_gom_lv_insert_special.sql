create or replace editionable trigger halodb.trg_gom_lv_insert_special before
    insert on halodb.gom_lv
    for each row
begin
    :new.lv_createtime := current_date;
    :new.lv_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_lv_insert_special enable;


-- sqlcl_snapshot {"hash":"4bba3606d50952db0f60aa4c8712eff1fb62a27d","type":"TRIGGER","name":"TRG_GOM_LV_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}