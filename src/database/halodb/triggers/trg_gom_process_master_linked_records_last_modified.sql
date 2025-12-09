create or replace editionable trigger halodb.trg_gom_process_master_linked_records_last_modified before
    insert or update on halodb.gom_process_master_linked_records
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_linked_records_last_modified enable;


-- sqlcl_snapshot {"hash":"c7401be027be52f86b5ca08cdc116e5fc8fd137e","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_LINKED_RECORDS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}