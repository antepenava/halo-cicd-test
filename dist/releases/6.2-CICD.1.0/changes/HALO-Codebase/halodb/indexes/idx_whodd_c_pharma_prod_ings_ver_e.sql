-- liquibase formatted sql
-- changeset HALODB:1764329273447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_ings_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_ings_ver_e.sql:null:62dc055179ae463a6b0906d80ef1a401fc154e1d:create

create index halodb.idx_whodd_c_pharma_prod_ings_ver_e on
    halodb.whodd_c_pharma_prod (
        ings,
        whodd_c_version_id,
        entity_id
    );

