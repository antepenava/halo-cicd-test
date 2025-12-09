-- liquibase formatted sql
-- changeset HALODB:1764329179661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_meddra_version.sql:null:38f08971efcdab9d8abb9a29b874382f91e0d0b7:create

create index halodb.idx_meddra_history_meddra_version on
    halodb.meddra_history (
        meddra_version
    );

