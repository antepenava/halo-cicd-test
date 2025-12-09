-- liquibase formatted sql
-- changeset HALODB:1764329271111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_ref_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_ref_code_ver_e.sql:null:d80c3249cd515d5dea3480b2de671899240e88a7:create

create index halodb.idx_whodd_c_med_prod_ref_code_ver_e on
    halodb.whodd_c_med_prod (
        reference_code,
        whodd_c_version_id,
        entity_id
    );

