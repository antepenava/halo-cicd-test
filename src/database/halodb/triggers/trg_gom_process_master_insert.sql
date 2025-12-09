create or replace editionable trigger halodb.trg_gom_process_master_insert before
    insert on halodb.gom_process_master
    for each row
begin
    :new.master_createtime := current_date;
    :new.master_deactivated := 0;
    :new.master_created_by := nvl(
        v('APP_USER'),
        'SYSTEM'
    );
end;
/

alter trigger halodb.trg_gom_process_master_insert enable;


-- sqlcl_snapshot {"hash":"c4899b486c318c275f2220372dae554eec07efec","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_INSERT","schemaName":"HALODB","sxml":""}