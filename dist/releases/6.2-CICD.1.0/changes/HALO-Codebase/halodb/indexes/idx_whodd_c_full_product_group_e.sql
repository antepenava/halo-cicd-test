-- liquibase formatted sql
-- changeset HALODB:1764329264759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_product_group_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_product_group_e.sql:null:5674721944b11eea0911f7323b95200b917bb42f:create

create index halodb.idx_whodd_c_full_product_group_e on
    halodb.whodd_c_full (
        product_group,
        whodd_c_version_id,
        entity_id
    );

