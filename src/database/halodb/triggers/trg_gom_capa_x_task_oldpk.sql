create or replace editionable trigger halodb.trg_gom_capa_x_task_oldpk before
    insert on halodb.gom_capa_x_task
    for each row
begin
    if :new.cxt_id is null then
        select
            halo.gom_capa_x_task_seq.nextval
        into :new.cxt_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_capa_x_task_oldpk enable;


-- sqlcl_snapshot {"hash":"7acee342b7a540c7b00b7abe4848bc261403c771","type":"TRIGGER","name":"TRG_GOM_CAPA_X_TASK_OLDPK","schemaName":"HALODB","sxml":""}