-- liquibase formatted sql
-- changeset HALODB:1764329811798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_keywords_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_keywords_oldpk.sql:null:e5c72a71a510ce4f0a40a87935f1562519952132:create

create or replace editionable trigger halodb.trg_gom_process_master_x_keywords_oldpk before
    insert on halodb.gom_process_master_x_keywords
    for each row
begin
    :new.id := halo.gom_master_keywords_seq.nextval;
end;
/

alter trigger halodb.trg_gom_process_master_x_keywords_oldpk enable;

