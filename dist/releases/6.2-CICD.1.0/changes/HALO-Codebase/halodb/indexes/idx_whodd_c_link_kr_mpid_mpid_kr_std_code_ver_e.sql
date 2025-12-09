-- liquibase formatted sql
-- changeset HALODB:1764329268587 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mpid_kr_std_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mpid_kr_std_code_ver_e.sql:null:a4067e8ed5d381863fd9b42ea3ce2a8474793be4:create

create unique index halodb.idx_whodd_c_link_kr_mpid_mpid_kr_std_code_ver_e on
    halodb.whodd_c_link_korea_mpid (
        med_prod_id,
        kr_std_prod_code,
        whodd_c_link_korea_version_id,
        entity_id
    );

