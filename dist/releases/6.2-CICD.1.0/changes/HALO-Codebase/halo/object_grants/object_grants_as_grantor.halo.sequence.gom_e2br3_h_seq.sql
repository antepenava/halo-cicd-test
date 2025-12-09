-- liquibase formatted sql
-- changeset HALO:1764324643363 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_e2br3_h_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_e2br3_h_seq.sql:null:3bec59beb98b96cd3e79f9b20d42f26da7cf673a:create

grant alter on halo.gom_e2br3_h_seq to halodb;

grant select on halo.gom_e2br3_h_seq to halodb;

-- grant select on halo.gom_e2br3_h_seq to insiferoot;

