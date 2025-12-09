create or replace editionable trigger halodb.trg_gom_process_master_x_assignee_upd before
    update on halodb.gom_process_master_x_assignee
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_x_assignee_upd enable;


-- sqlcl_snapshot {"hash":"57339a5f48476d97db3b81789b7d7b07749e8ad4","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_ASSIGNEE_UPD","schemaName":"HALODB","sxml":""}