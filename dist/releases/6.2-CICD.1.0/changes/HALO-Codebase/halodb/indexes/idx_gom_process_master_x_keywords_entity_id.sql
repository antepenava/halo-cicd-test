-- liquibase formatted sql
-- changeset HALODB:1764329137434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_keywords_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_keywords_entity_id.sql:null:28e549792c20ecd07b474cdbd44e45c79918ba43:create

create index halodb.idx_gom_process_master_x_keywords_entity_id on
    halodb.gom_process_master_x_keywords (
        entity_id
    );

