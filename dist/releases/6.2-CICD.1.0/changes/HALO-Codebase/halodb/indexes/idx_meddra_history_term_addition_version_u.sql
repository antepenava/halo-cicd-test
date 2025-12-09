-- liquibase formatted sql
-- changeset HALODB:1764329179945 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_history_term_addition_version_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_history_term_addition_version_u.sql:null:bb0544e07c83d5ec03a9070cfdebab246a3460aa:create

create index halodb.idx_meddra_history_term_addition_version_u on
    halodb.meddra_history ( upper(term_addition_version) );

