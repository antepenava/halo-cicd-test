create or replace editionable trigger halodb.trg_gom_rmd_x_territory_oldpk before
    insert on halodb.gom_rmd_x_territory
    for each row
begin
    if :new.rxt_id is null then
        select
            halo.gom_rmd_x_territory_seq.nextval
        into :new.rxt_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rmd_x_territory_oldpk enable;


-- sqlcl_snapshot {"hash":"f9aa9d8b29021895e441084d9e214994702d5a13","type":"TRIGGER","name":"TRG_GOM_RMD_X_TERRITORY_OLDPK","schemaName":"HALODB","sxml":""}