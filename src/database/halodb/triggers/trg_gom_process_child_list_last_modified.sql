create or replace editionable trigger halodb.trg_gom_process_child_list_last_modified before
    insert or update on halodb.gom_process_child_list
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_child_list_last_modified enable;


-- sqlcl_snapshot {"hash":"1e69466d96e8c0c86fd0081065c76c37d940cd35","type":"TRIGGER","name":"TRG_GOM_PROCESS_CHILD_LIST_LAST_MODIFIED","schemaName":"HALODB","sxml":""}