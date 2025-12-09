-- liquibase formatted sql
-- changeset HALODB:1764329807340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_study_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_study_oldpk.sql:null:fb37622c4d9be21457b4577c490b2570058c456b:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_study_oldpk before
    insert on halodb.gom_orgentity_x_study
    for each row
begin
    if :new.oxs_id is null then
        select
            halo.gom_orgentity_x_study_seq.nextval
        into :new.oxs_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentity_x_study_oldpk enable;

