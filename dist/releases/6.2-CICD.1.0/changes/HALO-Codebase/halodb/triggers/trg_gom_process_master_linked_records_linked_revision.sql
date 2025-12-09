-- liquibase formatted sql
-- changeset HALODB:1764329810785 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_linked_records_linked_revision.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_linked_records_linked_revision.sql:null:ecc538ca311b6fa3089fae448466329144936eee:create

create or replace editionable trigger halodb.trg_gom_process_master_linked_records_linked_revision before
    insert on halodb.gom_process_master_linked_records
    for each row
begin
    :new.linked_revision := halo.gom_current_prec_revision(process_record_id => :new.linked_master_id);
end;
/

alter trigger halodb.trg_gom_process_master_linked_records_linked_revision enable;

