-- liquibase formatted sql
-- changeset HALODB:1764329269678 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drn_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drn_ver_e.sql:null:0f4a60176601990bdac925c6f5405c7b4615f884:create

create index halodb.idx_whodd_c_med_prod_drn_ver_e on
    halodb.whodd_c_med_prod (
        drug_record_num,
        whodd_c_version_id,
        entity_id
    );

