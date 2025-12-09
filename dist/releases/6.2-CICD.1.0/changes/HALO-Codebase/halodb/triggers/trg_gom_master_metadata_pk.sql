-- liquibase formatted sql
-- changeset HALODB:1764329805265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_metadata_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_metadata_pk.sql:null:325764a1cd822a8c7e68801b4d676bfa98a9fea3:create

create or replace editionable trigger halodb.trg_gom_master_metadata_pk before
    insert on halodb.gom_master_metadata
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_master_metadata_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_master_metadata_pk enable;

