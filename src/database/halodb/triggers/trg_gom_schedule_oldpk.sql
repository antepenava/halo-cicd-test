create or replace editionable trigger halodb.trg_gom_schedule_oldpk before
    insert on halodb.gom_schedule
    for each row
begin
    if :new.schedule_id is null then
        select
            halo.gom_schedule_seq.nextval
        into :new.schedule_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_schedule_oldpk enable;


-- sqlcl_snapshot {"hash":"4caeb1525b101daf055fc95f614ad97c2202ff61","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_OLDPK","schemaName":"HALODB","sxml":""}