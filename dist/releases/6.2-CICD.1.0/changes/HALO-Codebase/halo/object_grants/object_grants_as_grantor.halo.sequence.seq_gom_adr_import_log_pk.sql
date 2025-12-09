-- liquibase formatted sql
-- changeset HALO:1764246138310 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_adr_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_adr_import_log_pk.sql:null:f4683b2b786146a1052d7daf0fdb2314705c0b50:create

grant select on halo.seq_gom_adr_import_log_pk to halodb;

