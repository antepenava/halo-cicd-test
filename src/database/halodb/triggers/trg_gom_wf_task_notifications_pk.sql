create or replace editionable trigger halodb.trg_gom_wf_task_notifications_pk before
    insert on halodb.gom_wf_task_notifications
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_wf_task_notifications_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_notifications_pk enable;


-- sqlcl_snapshot {"hash":"4c057e8bd8e86b65b932e2698b9d865fd5cefd95","type":"TRIGGER","name":"TRG_GOM_WF_TASK_NOTIFICATIONS_PK","schemaName":"HALODB","sxml":""}