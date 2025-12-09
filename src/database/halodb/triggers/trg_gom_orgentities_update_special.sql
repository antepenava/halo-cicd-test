create or replace editionable trigger halodb.trg_gom_orgentities_update_special before
    update on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_update_special enable;


-- sqlcl_snapshot {"hash":"c9787f55e134247df200e871694e21e415a3b7a2","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}