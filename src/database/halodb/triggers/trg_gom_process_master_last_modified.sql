create or replace editionable trigger halodb.trg_gom_process_master_last_modified before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_last_modified enable;


-- sqlcl_snapshot {"hash":"bfa4c236d45d97d6d4d84400dbca1c8693856cf5","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_LAST_MODIFIED","schemaName":"HALODB","sxml":""}