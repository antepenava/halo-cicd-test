create or replace editionable trigger halodb.trg_gom_rms_x_risk_oldpk before
    insert on halodb.gom_rms_x_risk
    for each row
begin
    if :new.rxr_id is null then
        select
            halo.gom_rms_x_risk_seq.nextval
        into :new.rxr_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rms_x_risk_oldpk enable;


-- sqlcl_snapshot {"hash":"8bdf248733684becab953e94fc4c1444eb0ba4da","type":"TRIGGER","name":"TRG_GOM_RMS_X_RISK_OLDPK","schemaName":"HALODB","sxml":""}