-- liquibase formatted sql
-- changeset HALODB:1764329263984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_generic_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_generic_e.sql:null:1a8a4379dbc8a935058e2212f51460d5beaf8255:create

create index halodb.idx_whodd_c_full_generic_e on
    halodb.whodd_c_full (
        generic,
        whodd_c_version_id,
        entity_id
    );

