-- liquibase formatted sql
-- changeset HALO:1764246140034 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_duplicate_search_results_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_duplicate_search_results_pk.sql:null:b746b842b12afff922375ccbbc959e8c6fb18de3:create

grant select on halo.seq_gom_duplicate_search_results_pk to halodb;

