-- liquibase formatted sql
-- changeset HALO:1764324644628 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_master_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_master_seq.sql:null:273b278b849d6ef0df6a489374f816821fb65623:create

grant alter on halo.gom_process_master_seq to halodb;

grant select on halo.gom_process_master_seq to halodb;

-- grant select on halo.gom_process_master_seq to insiferoot;

