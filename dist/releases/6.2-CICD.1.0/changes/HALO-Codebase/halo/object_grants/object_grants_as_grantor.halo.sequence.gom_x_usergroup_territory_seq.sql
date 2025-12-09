-- liquibase formatted sql
-- changeset HALO:1764324646658 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_x_usergroup_territory_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_x_usergroup_territory_seq.sql:null:4df7321ce8ce33f7499cf7d115da1347b071aa05:create

grant alter on halo.gom_x_usergroup_territory_seq to halodb;

grant select on halo.gom_x_usergroup_territory_seq to halodb;

-- grant select on halo.gom_x_usergroup_territory_seq to insiferoot;

