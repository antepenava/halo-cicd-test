-- liquibase formatted sql
-- changeset HALO:1764324645639 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_search_configuration_group_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_search_configuration_group_seq.sql:null:27ac90b9da1037d66b3b5cd44de0ca4294851d62:create

grant alter on halo.gom_search_configuration_group_seq to halodb;

grant select on halo.gom_search_configuration_group_seq to halodb;

-- grant select on halo.gom_search_configuration_group_seq to insiferoot;

