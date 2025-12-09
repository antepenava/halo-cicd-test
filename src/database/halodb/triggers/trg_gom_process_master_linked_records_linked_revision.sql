create or replace editionable trigger halodb.trg_gom_process_master_linked_records_linked_revision before
    insert on halodb.gom_process_master_linked_records
    for each row
begin
    :new.linked_revision := halo.gom_current_prec_revision(process_record_id => :new.linked_master_id);
end;
/

alter trigger halodb.trg_gom_process_master_linked_records_linked_revision enable;


-- sqlcl_snapshot {"hash":"53e7f06c1ea5832efd04cc2868cc23b93ed0f5ca","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_LINKED_RECORDS_LINKED_REVISION","schemaName":"HALODB","sxml":""}