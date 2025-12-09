-- liquibase formatted sql
-- changeset HALODB:1764329259040 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_drn_kr_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_drn_kr_code_ver_e.sql:null:fa1c122d18e4e95380795a5e4ea8ab494b5bcb26:create

create index halodb.idx_whodd_b_link_kr_mpid_drn_kr_code_ver_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        kr_std_prod_code,
        whodd_b_link_korea_version_id,
        entity_id
    );

