-- liquibase formatted sql
-- changeset HALODB:1764329822545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_entities_ins.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_entities_ins.sql:null:0e1ac7761998fd7d2784cc96e489d18531fecadf:create

create or replace editionable trigger halodb.trg_gom_user_entities_ins before
    insert on halodb.gom_user_entities
    for each row
begin
    :new.created_date := current_date;
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_user_entities_ins enable;

