-- liquibase formatted sql
-- changeset HALODB:1764329251150 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_sdb_actions_data_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_sdb_actions_data_entity_id.sql:null:cf7a56b73ab54eed1dbfe59ef124056e8895ef97:create

create index halodb.idx_sdb_actions_data_entity_id on
    halodb.sdb_actions_data (
        entity_id
    );

