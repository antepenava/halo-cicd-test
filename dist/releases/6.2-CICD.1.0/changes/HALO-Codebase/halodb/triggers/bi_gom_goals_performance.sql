-- liquibase formatted sql
-- changeset HALODB:1764329733964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\bi_gom_goals_performance.sql
-- sqlcl_snapshot src/database/halodb/triggers/bi_gom_goals_performance.sql:null:37280b2be22c981658a54c71893aef6d328c434b:create

create or replace editionable trigger halodb.bi_gom_goals_performance before
    insert on halodb.gom_goals_performance
    for each row
begin
    if :new.id is null then
        select
            halo.gom_goals_performance_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.bi_gom_goals_performance enable;

