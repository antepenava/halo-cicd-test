create or replace editionable trigger halodb.trg_gom_rmd_x_risk_oldpk before
    insert on halodb.gom_rmd_x_risk
    for each row
begin
    if :new.rxr_id is null then
        select
            halo.gom_rmd_x_risk_seq.nextval
        into :new.rxr_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rmd_x_risk_oldpk enable;


-- sqlcl_snapshot {"hash":"af966d7762e1e9b24fd0f89cb0f65bd0c5899a07","type":"TRIGGER","name":"TRG_GOM_RMD_X_RISK_OLDPK","schemaName":"HALODB","sxml":""}