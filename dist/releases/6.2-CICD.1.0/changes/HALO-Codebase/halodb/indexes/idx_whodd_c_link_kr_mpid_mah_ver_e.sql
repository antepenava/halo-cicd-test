-- liquibase formatted sql
-- changeset HALODB:1764329268514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mah_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mah_ver_e.sql:null:2de54c17f1bb5b3e5e2fee137bfc78321aa3c320:create

create index halodb.idx_whodd_c_link_kr_mpid_mah_ver_e on
    halodb.whodd_c_link_korea_mpid (
        marketing_auth_holder,
        whodd_c_link_korea_version_id,
        entity_id
    );

