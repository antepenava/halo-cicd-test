-- liquibase formatted sql
-- changeset HALO:1764324643846 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_lit_search_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_lit_search_seq.sql:null:57cd0ccbac164d866d9d3751e4b2ec0e5001b182:create

grant alter on halo.gom_lit_search_seq to halodb;

grant select on halo.gom_lit_search_seq to halodb;

-- grant select on halo.gom_lit_search_seq to insiferoot;

