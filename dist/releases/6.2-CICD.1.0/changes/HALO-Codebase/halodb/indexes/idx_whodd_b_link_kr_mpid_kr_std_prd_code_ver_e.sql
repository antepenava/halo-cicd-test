-- liquibase formatted sql
-- changeset HALODB:1764329259322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_kr_std_prd_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_kr_std_prd_code_ver_e.sql:null:11cfd0787b96b74ac1837e38159213428c18520d:create

create index halodb.idx_whodd_b_link_kr_mpid_kr_std_prd_code_ver_e on
    halodb.whodd_b_link_korea_mpid (
        kr_std_prod_code,
        whodd_b_link_korea_version_id,
        entity_id
    );

