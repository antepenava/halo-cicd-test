-- liquibase formatted sql
-- changeset HALODB:1764329737721 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreement_x_org_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreement_x_org_oldpk.sql:null:4a9a60d7523e27eb7b94b07a3c4bcc28ceb465fb:create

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

