-- liquibase formatted sql
-- changeset HALO:1764324644249 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_orgentity_x_orgentity_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_orgentity_x_orgentity_seq.sql:null:13db37495bd83118db791f98cf08d3e0dc3db704:create

grant alter on halo.gom_orgentity_x_orgentity_seq to halodb;

grant select on halo.gom_orgentity_x_orgentity_seq to halodb;

-- grant select on halo.gom_orgentity_x_orgentity_seq to insiferoot;

