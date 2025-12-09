-- liquibase formatted sql
-- changeset HALODB:1764329278429 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_pk.sql:null:be2cf98ae3d66e64a6acae7c16ab5db5db908a58:create

create unique index halodb.idx_whodd_c_unit_pk on
    halodb.whodd_c_unit (
        whodd_c_unit_id
    );

