create or replace editionable trigger halodb.trg_gom_capa_x_task_last_modified before
    insert or update on halodb.gom_capa_x_task
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_capa_x_task_last_modified enable;


-- sqlcl_snapshot {"hash":"d2cea6eca0b4600d3b6ba9067bf24de506979335","type":"TRIGGER","name":"TRG_GOM_CAPA_X_TASK_LAST_MODIFIED","schemaName":"HALODB","sxml":""}