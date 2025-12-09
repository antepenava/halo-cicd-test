-- liquibase formatted sql
-- changeset HALODB:1764329271173 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_seq_num1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_seq_num1_ver_e.sql:null:23786f54052a3be986bdf25c4a841d5657c94a5f:create

create index halodb.idx_whodd_c_med_prod_seq_num1_ver_e on
    halodb.whodd_c_med_prod (
        seq_num1,
        whodd_c_version_id,
        entity_id
    );

