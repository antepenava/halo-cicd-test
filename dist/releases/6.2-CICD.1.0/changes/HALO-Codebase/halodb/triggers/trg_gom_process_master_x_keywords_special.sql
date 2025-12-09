-- liquibase formatted sql
-- changeset HALODB:1764329811876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_keywords_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_keywords_special.sql:null:3c97d808f29c68acda2256bbb044ec7d359bb814:create

create or replace editionable trigger halodb.trg_gom_process_master_x_keywords_special before
    insert on halodb.gom_process_master_x_keywords
    for each row
begin
    :new.create_time := current_timestamp;
    :new.modified_time := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_keywords_special enable;

