-- liquibase formatted sql
-- changeset HALODB:1764329142858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_delete_log_entity_id.sql:null:c30bf96ee8598c007477641a45ec9b8ab3b437c3:create

create index halodb.idx_gom_search_configuration_delete_log_entity_id on
    halodb.gom_search_configuration_delete_log (
        entity_id
    );

