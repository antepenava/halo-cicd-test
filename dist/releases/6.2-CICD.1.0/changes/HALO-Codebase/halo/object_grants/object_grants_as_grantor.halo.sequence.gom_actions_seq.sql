-- liquibase formatted sql
-- changeset HALO:1764324641168 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_actions_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_actions_seq.sql:null:718149a434a98a6d84fe477691bd619829d068ad:create

grant alter on halo.gom_actions_seq to halodb;

grant select on halo.gom_actions_seq to halodb;

-- grant select on halo.gom_actions_seq to insiferoot;

