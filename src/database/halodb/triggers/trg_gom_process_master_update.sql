create or replace editionable trigger halodb.trg_gom_process_master_update before
    insert or update on halodb.gom_process_master
    for each row
begin
    :new.master_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_update enable;


-- sqlcl_snapshot {"hash":"3894decc94e9927baa1185312ce99a495253f535","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_UPDATE","schemaName":"HALODB","sxml":""}