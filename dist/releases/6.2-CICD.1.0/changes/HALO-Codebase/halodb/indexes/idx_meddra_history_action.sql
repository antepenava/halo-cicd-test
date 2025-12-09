-- liquibase formatted sql
-- changeset HALODB:1764329179286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_action.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_action.sql:null:bf23955afec2c8b7a3635caef66d8c0d58c7cba1:create

create index halodb.idx_meddra_history_action on
    halodb.meddra_history (
        action
    );

