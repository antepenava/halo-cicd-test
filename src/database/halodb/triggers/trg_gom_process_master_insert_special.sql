create or replace editionable trigger halodb.trg_gom_process_master_insert_special before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_date;
    :new.master_deactivated := 0;
    :new.master_created_by := v('APP_USER');
end;
/

alter trigger halodb.trg_gom_process_master_insert_special enable;


-- sqlcl_snapshot {"hash":"2d631e4247a374b98d6599b0d4822bdb1b33bcc7","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}