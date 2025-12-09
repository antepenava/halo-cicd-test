create or replace editionable trigger halodb.trg_gom_process_child_last_modified before
    insert or update on halodb.gom_process_child
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_child_last_modified enable;


-- sqlcl_snapshot {"hash":"a7dc4985dec75fe6f94318f20f762e704b05d44a","type":"TRIGGER","name":"TRG_GOM_PROCESS_CHILD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}