-- liquibase formatted sql
-- changeset HALODB:1764329803373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_insert_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_insert_oldpk.sql:null:17cfcf1d958aea98aeb077964287f840d1c39c40:create

create or replace editionable trigger halodb.trg_gom_lv_insert_oldpk before
    insert on halodb.gom_lv
    for each row
begin
    if :new.lv_id is null then
        :new.lv_id := halo.gom_lv_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_lv_insert_oldpk enable;

