-- liquibase formatted sql
-- changeset HALODB:1764329814578 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_risk_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_risk_oldpk.sql:null:c4a16f76529828e5201059964e2890b0fc1ff269:create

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

