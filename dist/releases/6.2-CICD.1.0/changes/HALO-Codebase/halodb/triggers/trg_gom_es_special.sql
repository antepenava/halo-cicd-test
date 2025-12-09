-- liquibase formatted sql
-- changeset HALODB:1764329800999 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_es_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_es_special.sql:null:0a85fa9b6dd2b5ffcfe7bc3b6b37ca5a49a73150:create

create or replace editionable trigger halodb.trg_gom_es_special before
    insert on halodb.gom_es
    for each row
begin
    :new.es_completed_time := current_date;
end;
/

alter trigger halodb.trg_gom_es_special enable;

