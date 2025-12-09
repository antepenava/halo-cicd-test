-- liquibase formatted sql
-- changeset HALODB:1764329814981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_rmm_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_rmm_oldpk.sql:null:b928c5fb3270dd2771ffdc819664e451458df1e9:create

create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_oldpk before
    insert on halodb.gom_rmd_x_rmm
    for each row
begin
    if :new.rxr_id is null then
        select
            halo.gom_rmd_x_rmm_seq.nextval
        into :new.rxr_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_oldpk enable;

