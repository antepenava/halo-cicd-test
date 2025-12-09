-- liquibase formatted sql
-- changeset HALODB:1764329737378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_activity_reg_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_activity_reg_special.sql:null:bec31e7391483f13d6973104de400e229b540e20:create

create or replace editionable trigger halodb.trg_gom_activity_reg_special before
    insert on halodb.gom_activity_reg
    for each row
begin
    :new.createtime := current_date;
end;
/

alter trigger halodb.trg_gom_activity_reg_special enable;

