create or replace editionable trigger halodb.trg_gom_capa_x_group_oldpk before
    insert on halodb.gom_capa_x_group
    for each row
begin
    if :new.cxg_id is null then
        select
            halo.gom_capa_x_group_seq.nextval
        into :new.cxg_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_capa_x_group_oldpk enable;


-- sqlcl_snapshot {"hash":"2ffaf92fdd86fddc1736cd25ce9e5430dd015d65","type":"TRIGGER","name":"TRG_GOM_CAPA_X_GROUP_OLDPK","schemaName":"HALODB","sxml":""}