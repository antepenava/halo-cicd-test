-- liquibase formatted sql
-- changeset HALODB:1764329736138 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_argus_x_gom_regreq_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_argus_x_gom_regreq_oldpk.sql:null:9cb1f137d37a181cb82c9785d29b99f109c1df69:create

create or replace editionable trigger halodb.trg_argus_x_gom_regreq_oldpk before
    insert on halodb.sdb_x_gom_regreq
    for each row
begin
    if :new.id is null then
        select
            halo.argus_x_gom_regreq_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_argus_x_gom_regreq_oldpk enable;

