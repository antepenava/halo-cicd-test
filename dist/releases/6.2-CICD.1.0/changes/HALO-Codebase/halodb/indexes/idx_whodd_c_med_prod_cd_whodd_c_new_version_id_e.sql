-- liquibase formatted sql
-- changeset HALODB:1764329269231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_whodd_c_new_version_id_e.sql:null:409ddd038be639e5c5a6c63478eda7dcccc21063:create

create index halodb.idx_whodd_c_med_prod_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_med_prod_cd (
        whodd_c_new_version_id,
        entity_id
    );

