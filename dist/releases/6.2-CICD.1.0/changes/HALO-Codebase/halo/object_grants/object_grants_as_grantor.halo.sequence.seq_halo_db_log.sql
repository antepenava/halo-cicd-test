-- liquibase formatted sql
-- changeset HALO:1764324655594 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_halo_db_log.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_halo_db_log.sql:null:a7044e05ce52e9b7d4085b4a1a607da1dc2407b2:create

grant alter on halo.seq_halo_db_log to halodb;

grant select on halo.seq_halo_db_log to halodb;

-- grant select on halo.seq_halo_db_log to insiferoot;

