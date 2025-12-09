create or replace editionable trigger halodb.trg_gom_wf_task_actions_pk before
    insert on halodb.gom_wf_task_actions
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_wf_task_actions_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_actions_pk enable;


-- sqlcl_snapshot {"hash":"aa320ac0fbb1c8054bfb83e7f82678a5214878e0","type":"TRIGGER","name":"TRG_GOM_WF_TASK_ACTIONS_PK","schemaName":"HALODB","sxml":""}