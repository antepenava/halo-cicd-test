-- liquibase formatted sql
-- changeset HALODB:1764329264959 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_reference_year_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_reference_year_e.sql:null:dfd30cfe6eb6a40c3179dffacd03f6027f664ae2:create

create index halodb.idx_whodd_c_full_reference_year_e on
    halodb.whodd_c_full (
        reference_year,
        whodd_c_version_id,
        entity_id
    );

