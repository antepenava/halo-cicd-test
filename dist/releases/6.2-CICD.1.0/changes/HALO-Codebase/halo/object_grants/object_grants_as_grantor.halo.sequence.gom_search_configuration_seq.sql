-- liquibase formatted sql
-- changeset HALO:1764324645692 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_search_configuration_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_search_configuration_seq.sql:null:55018e779be5a54a2d976038902fb0deae5e913f:create

grant alter on halo.gom_search_configuration_seq to halodb;

grant select on halo.gom_search_configuration_seq to halodb;

-- grant select on halo.gom_search_configuration_seq to insiferoot;

