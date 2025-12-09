-- liquibase formatted sql
-- changeset HALO:1764324646249 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_usergroups_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_usergroups_seq.sql:null:788372cb188d480d329837a44992c6222ecbe8a8:create

grant alter on halo.gom_usergroups_seq to halodb;

grant select on halo.gom_usergroups_seq to halodb;

-- grant select on halo.gom_usergroups_seq to insiferoot;

