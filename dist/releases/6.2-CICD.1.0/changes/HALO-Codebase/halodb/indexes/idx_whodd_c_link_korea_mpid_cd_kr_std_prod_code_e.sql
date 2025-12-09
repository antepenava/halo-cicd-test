-- liquibase formatted sql
-- changeset HALODB:1764329267464 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_kr_std_prod_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_kr_std_prod_code_e.sql:null:77f829adb630032586c13cc0ea49a16ac1dc9912:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_kr_std_prod_code_e on
    halodb.whodd_c_link_korea_mpid_cd (
        kr_std_prod_code,
        entity_id
    );

