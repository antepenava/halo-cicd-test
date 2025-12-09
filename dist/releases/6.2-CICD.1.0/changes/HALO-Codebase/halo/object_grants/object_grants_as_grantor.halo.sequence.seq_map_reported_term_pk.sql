-- liquibase formatted sql
-- changeset HALO:1764324656320 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_map_reported_term_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_map_reported_term_pk.sql:null:647aea041c157e269dae06d63005e6a56cb7ce24:create

grant alter on halo.seq_map_reported_term_pk to halodb;

grant select on halo.seq_map_reported_term_pk to halodb;

-- grant select on halo.seq_map_reported_term_pk to insiferoot;

