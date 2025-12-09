-- liquibase formatted sql
-- changeset HALODB:1764329816233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_risk_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_risk_oldpk.sql:null:b7b9d404677a3e6a9a750ed54c7d8ed0fc85156e:create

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

