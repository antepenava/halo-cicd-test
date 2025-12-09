create or replace editionable trigger halodb.trg_gom_agreement_x_org_oldpk before
    insert on halodb.gom_agreement_x_org
    for each row
begin
    if :new.axo_id is null then
        select
            halo.gom_agreement_x_org_seq.nextval
        into :new.axo_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_agreement_x_org_oldpk enable;


-- sqlcl_snapshot {"hash":"94addce85195184a7e4a9dde398b19c545a14a7d","type":"TRIGGER","name":"TRG_GOM_AGREEMENT_X_ORG_OLDPK","schemaName":"HALODB","sxml":""}