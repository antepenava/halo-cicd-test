-- liquibase formatted sql
-- changeset HALODB:1764329822845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_oldpk.sql:null:7fa0468bd5d66575b3c07ac6fd55f1931529fe64:create

create or replace editionable trigger halodb.trg_gom_user_oldpk before
    insert on halodb.gom_users
    for each row
begin
    if :new.user_id is null then
        select
            halo.gom_user_seq.nextval
        into :new.user_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_user_oldpk enable;

