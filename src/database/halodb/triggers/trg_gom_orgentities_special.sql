create or replace editionable trigger halodb.trg_gom_orgentities_special before
    insert on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_createtime := current_date;
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_special enable;


-- sqlcl_snapshot {"hash":"6afe3258127ce5611a60d528a08d41dd16308b57","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_SPECIAL","schemaName":"HALODB","sxml":""}