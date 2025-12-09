-- liquibase formatted sql
-- changeset HALODB:1764329805344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_metadata_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_metadata_special.sql:null:21734daa2ebf7feb2ec26fd43518cc8137ca03e4:create

create or replace editionable trigger halodb.trg_gom_master_metadata_special before
    insert on halodb.gom_master_metadata
    for each row
begin
    :new.create_time := current_timestamp;
end;
/

alter trigger halodb.trg_gom_master_metadata_special enable;

