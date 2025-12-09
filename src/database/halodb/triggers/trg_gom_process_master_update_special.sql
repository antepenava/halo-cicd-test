create or replace editionable trigger halodb.trg_gom_process_master_update_special before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.master_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_update_special enable;


-- sqlcl_snapshot {"hash":"2b24a98e4bfd0578cf64ef6ade0a133ee75c696b","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}