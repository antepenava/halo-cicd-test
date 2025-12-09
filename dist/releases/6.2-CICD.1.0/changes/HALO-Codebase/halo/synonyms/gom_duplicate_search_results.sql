-- liquibase formatted sql
-- changeset HALO:1764328965666 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_duplicate_search_results.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_duplicate_search_results.sql:null:6caa1e6e7541c54b28ff4ade2f34d9547849d328:create

create or replace editionable synonym halo.gom_duplicate_search_results for halodb.vw_gom_duplicate_search_results;

