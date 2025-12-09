-- liquibase formatted sql
-- changeset HALO:1764324644582 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_master_linked_records_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_master_linked_records_seq.sql:null:1b989534ba2c4f45ba3fc5ff462b7fde3e939cde:create

grant alter on halo.gom_process_master_linked_records_seq to halodb;

grant select on halo.gom_process_master_linked_records_seq to halodb;

-- grant select on halo.gom_process_master_linked_records_seq to insiferoot;

