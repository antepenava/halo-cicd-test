-- liquibase formatted sql
-- changeset HALODB:1764329179605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_meddra_history_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_meddra_history_id.sql:null:a6d8c6a839301c2b175f81c16cd5275e2ecc6ae1:create

create index halodb.idx_meddra_history_meddra_history_id on
    halodb.meddra_history (
        meddra_history_id
    );

