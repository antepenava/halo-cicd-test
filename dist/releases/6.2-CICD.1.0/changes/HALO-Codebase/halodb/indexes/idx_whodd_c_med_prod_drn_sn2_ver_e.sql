-- liquibase formatted sql
-- changeset HALODB:1764329269605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drn_sn2_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drn_sn2_ver_e.sql:null:54c84dc2af2081da70e464043b4fec41c7a766a7:create

create index halodb.idx_whodd_c_med_prod_drn_sn2_ver_e on
    halodb.whodd_c_med_prod (
        drug_record_num,
        seq_num2,
        whodd_c_version_id,
        entity_id
    );

