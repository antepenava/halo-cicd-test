-- liquibase formatted sql
-- changeset HALODB:1764329180159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_type.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_type.sql:null:fc9666f291759deb88fd8f80e289582cf3904a9a:create

create index halodb.idx_meddra_history_term_type on
    halodb.meddra_history (
        term_type
    );

