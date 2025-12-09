-- liquibase formatted sql
-- changeset HALODB:1764329254820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_cntrs_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_cntrs_code_ver_e.sql:null:ecbd27de7e1578674ad2c1c37d3567a83715c4b6:create

create unique index halodb.idx_whodd_b_cntrs_code_ver_e on
    halodb.whodd_b_countries (
        country_code,
        whodd_b_version_id,
        entity_id
    );

