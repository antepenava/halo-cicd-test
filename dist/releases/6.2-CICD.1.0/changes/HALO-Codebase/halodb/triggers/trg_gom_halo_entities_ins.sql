-- liquibase formatted sql
-- changeset HALODB:1764329802284 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_halo_entities_ins.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_halo_entities_ins.sql:null:ef7d9bf5054b1150ba8688a3ae799a7f15485c0a:create

create or replace editionable trigger halodb.trg_gom_halo_entities_ins before
    insert on halodb.gom_halo_entities
    for each row
begin
    if :new.entity_id is null then
        :new.entity_id := halo.gom_halo_entities_seq.nextval;
    end if;

    :new.created_date := current_date;
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_entities_ins enable;

