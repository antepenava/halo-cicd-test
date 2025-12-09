-- liquibase formatted sql
-- changeset HALODB:1764329257020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ing_cas_number_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ing_cas_number_ver_e.sql:null:aba017e84dcf0d3bd24b0b65cc2bd713957b274e:create

create index halodb.idx_whodd_b_ing_cas_number_ver_e on
    halodb.whodd_b_ingredients (
        cas_number,
        whodd_b_version_id,
        entity_id
    );

