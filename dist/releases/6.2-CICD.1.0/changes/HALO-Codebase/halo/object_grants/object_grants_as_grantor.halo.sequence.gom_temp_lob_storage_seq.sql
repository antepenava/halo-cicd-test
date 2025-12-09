-- liquibase formatted sql
-- changeset HALO:1764324645747 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_temp_lob_storage_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_temp_lob_storage_seq.sql:null:32524630fbe5d3d2a9f1a5b135267c0b9a1f543f:create

grant alter on halo.gom_temp_lob_storage_seq to halodb;

grant select on halo.gom_temp_lob_storage_seq to halodb;

-- grant select on halo.gom_temp_lob_storage_seq to insiferoot;

