-- liquibase formatted sql
-- changeset HALO:1764324646073 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_user_other_organizations_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_user_other_organizations_seq.sql:null:ca6ea6b058cd180fca7ede6b8bfcae0ff740f04b:create

grant alter on halo.gom_user_other_organizations_seq to halodb;

grant select on halo.gom_user_other_organizations_seq to halodb;

-- grant select on halo.gom_user_other_organizations_seq to insiferoot;

