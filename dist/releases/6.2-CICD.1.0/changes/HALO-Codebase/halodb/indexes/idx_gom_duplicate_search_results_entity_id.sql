-- liquibase formatted sql
-- changeset HALODB:1764329114867 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_duplicate_search_results_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_duplicate_search_results_entity_id.sql:null:300869948347063bf44ee52e8f03f7bb93b6b61c:create

create index halodb.idx_gom_duplicate_search_results_entity_id on
    halodb.gom_duplicate_search_results (
        entity_id
    );

