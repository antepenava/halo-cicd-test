-- liquibase formatted sql
-- changeset HALODB:1764329270921 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_pharma_form_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_pharma_form_id_ver_e.sql:null:fd0f3a9cb69b1d0ad8c62d0e7ef336cf3688356d:create

create index halodb.idx_whodd_c_med_prod_pharma_form_id_ver_e on
    halodb.whodd_c_med_prod (
        pharma_form_id,
        whodd_c_version_id,
        entity_id
    );

