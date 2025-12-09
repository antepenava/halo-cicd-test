-- liquibase formatted sql
-- changeset HALODB:1764329270463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_ings_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_ings_ver_e.sql:null:be62c91cbde96c09e095d636285d5034ffdcf6e4:create

create index halodb.idx_whodd_c_med_prod_ings_ver_e on
    halodb.whodd_c_med_prod (
        ings,
        whodd_c_version_id,
        entity_id
    );

