-- liquibase formatted sql
-- changeset HALO:1764324646295 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_users_in_groups_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_users_in_groups_seq.sql:null:52bf15c49d8fff7f23f93f843bedb9bcc31247a9:create

grant alter on halo.gom_users_in_groups_seq to halodb;

grant select on halo.gom_users_in_groups_seq to halodb;

-- grant select on halo.gom_users_in_groups_seq to insiferoot;

