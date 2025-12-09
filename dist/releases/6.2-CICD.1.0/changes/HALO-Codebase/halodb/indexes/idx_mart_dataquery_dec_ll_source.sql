-- liquibase formatted sql
-- changeset HALODB:1764329174667 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_source.sql:null:03936825d575612c16efb3a81ae41ae190e09aec:create

create index halodb.idx_mart_dataquery_dec_ll_source on
    halodb.mart_dataquery_dec_ll (
        source
    );

