create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_oldpk before
    insert on halodb.gom_orgentity_x_orgentity
    for each row
begin
    if :new.oxo_id is null then
        select
            halo.gom_orgentity_x_orgentity_seq.nextval
        into :new.oxo_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_oldpk disable;


-- sqlcl_snapshot {"hash":"e84cf5129d3b93d1b8800fa3a667e0c6f3f4f499","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_ORGENTITY_OLDPK","schemaName":"HALODB","sxml":""}