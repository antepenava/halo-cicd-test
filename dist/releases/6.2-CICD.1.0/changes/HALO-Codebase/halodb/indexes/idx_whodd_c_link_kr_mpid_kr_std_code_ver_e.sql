-- liquibase formatted sql
-- changeset HALODB:1764329268168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_kr_std_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_kr_std_code_ver_e.sql:null:7d7fd9de1bf2eee832aca45ed59512070e6912a5:create

create index halodb.idx_whodd_c_link_kr_mpid_kr_std_code_ver_e on
    halodb.whodd_c_link_korea_mpid (
        kr_std_prod_code,
        whodd_c_link_korea_version_id,
        entity_id
    );

