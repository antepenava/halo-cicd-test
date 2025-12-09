-- liquibase formatted sql
-- changeset HALODB:1764329269471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drn_sn12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drn_sn12_ver_e.sql:null:16ef702d41096541c1f5c6fcdd4dea54893fee64:create

create index halodb.idx_whodd_c_med_prod_drn_sn12_ver_e on
    halodb.whodd_c_med_prod (
        drug_record_num,
        seq_num1,
        seq_num2,
        whodd_c_version_id,
        entity_id
    );

