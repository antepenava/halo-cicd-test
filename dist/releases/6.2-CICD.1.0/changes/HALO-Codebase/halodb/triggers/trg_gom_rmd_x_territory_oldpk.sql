-- liquibase formatted sql
-- changeset HALODB:1764329815422 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_territory_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_territory_oldpk.sql:null:1f8dd232cf523efeaf7f5734d8c40bbb7cae28ad:create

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

