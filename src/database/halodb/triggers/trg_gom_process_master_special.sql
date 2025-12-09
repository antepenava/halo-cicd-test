create or replace editionable trigger halodb.trg_gom_process_master_special before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_timestamp;
    :new.master_created_by := current_timestamp;
    :new.master_deactivated := 0;
end;
/

alter trigger halodb.trg_gom_process_master_special enable;


-- sqlcl_snapshot {"hash":"680c21b53de26a06296e6b28712b7df64f917601","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_SPECIAL","schemaName":"HALODB","sxml":""}