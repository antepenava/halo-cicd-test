create or replace editionable trigger halodb.trg_gom_risk_x_rmm_oldpk before
    insert on halodb.gom_risk_x_rmm
    for each row
begin
    if :new.rxr_id is null then
        select
            halo.gom_risk_x_rmm_seq.nextval
        into :new.rxr_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_risk_x_rmm_oldpk enable;


-- sqlcl_snapshot {"hash":"a605cfb93e6f34d5af10b057f5af44caeb1cd51c","type":"TRIGGER","name":"TRG_GOM_RISK_X_RMM_OLDPK","schemaName":"HALODB","sxml":""}