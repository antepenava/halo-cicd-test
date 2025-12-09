create or replace editionable trigger halodb.trg_gom_schedule_instances_oldpk before
    insert on halodb.gom_schedule_instances
    for each row
begin
    if :new.schedule_instance_id is null then
        select
            halo.gom_schedule_instances_seq.nextval
        into :new.schedule_instance_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_schedule_instances_oldpk enable;


-- sqlcl_snapshot {"hash":"a7ddd5a0ca143713e23933b5fff9f26014a771a7","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_INSTANCES_OLDPK","schemaName":"HALODB","sxml":""}