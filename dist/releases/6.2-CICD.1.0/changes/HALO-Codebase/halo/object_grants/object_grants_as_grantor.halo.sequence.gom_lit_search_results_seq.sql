-- liquibase formatted sql
-- changeset HALO:1764324643804 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_lit_search_results_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_lit_search_results_seq.sql:null:8000cc363c14e57109fa5408234dd80c3009b094:create

grant alter on halo.gom_lit_search_results_seq to halodb;

grant select on halo.gom_lit_search_results_seq to halodb;

-- grant select on halo.gom_lit_search_results_seq to insiferoot;

