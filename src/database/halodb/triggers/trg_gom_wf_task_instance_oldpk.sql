create or replace editionable trigger halodb.trg_gom_wf_task_instance_oldpk before
    insert on halodb.gom_wf_task_instance
    for each row
begin
    if :new.wf_task_instance_id is null then
        select
            halo.gom_wf_task_instance_seq.nextval
        into :new.wf_task_instance_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_instance_oldpk enable;


-- sqlcl_snapshot {"hash":"50cb914ce2533e6079052c6e78623eecf2bd5231","type":"TRIGGER","name":"TRG_GOM_WF_TASK_INSTANCE_OLDPK","schemaName":"HALODB","sxml":""}