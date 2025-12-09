-- liquibase formatted sql
-- changeset HALODB:1764329814152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_risk_x_rmm_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_risk_x_rmm_oldpk.sql:null:27124eb005ec452b449d85b963a95d38025f5b86:create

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

