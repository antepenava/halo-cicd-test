create or replace editionable trigger halodb.trg_gom_activity_reg_special before
    insert on halodb.gom_activity_reg
    for each row
begin
    :new.createtime := current_date;
end;
/

alter trigger halodb.trg_gom_activity_reg_special enable;


-- sqlcl_snapshot {"hash":"68e8906b99431b0a4eec91059be81d15d7997c79","type":"TRIGGER","name":"TRG_GOM_ACTIVITY_REG_SPECIAL","schemaName":"HALODB","sxml":""}