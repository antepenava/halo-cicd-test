-- liquibase formatted sql
-- changeset HALODB:1764329270662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_mah_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_mah_ver_e.sql:null:3887e830b86c11155356ad76eed01010437fa6d3:create

create index halodb.idx_whodd_c_med_prod_mah_ver_e on
    halodb.whodd_c_med_prod (
        marketing_auth_holder,
        whodd_c_version_id,
        entity_id
    );

