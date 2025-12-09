-- liquibase formatted sql
-- changeset HALODB:1764329823222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_other_organizations_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_other_organizations_pk.sql:null:fbe5761bda577d2a5782c11df4de978285c0cdf2:create

create or replace editionable trigger halodb.trg_gom_user_other_organizations_pk before
    insert on halodb.gom_user_other_organizations
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_user_other_organizations_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_user_other_organizations_pk enable;

