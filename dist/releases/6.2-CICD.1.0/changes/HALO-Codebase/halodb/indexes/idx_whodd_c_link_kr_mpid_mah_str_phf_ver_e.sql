-- liquibase formatted sql
-- changeset HALODB:1764329268300 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mah_str_phf_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mah_str_phf_ver_e.sql:null:8a2b07f0effde1f892e45ec744bcb99bd2fb7411:create

create index halodb.idx_whodd_c_link_kr_mpid_mah_str_phf_ver_e on
    halodb.whodd_c_link_korea_mpid (
        marketing_auth_holder,
        strength_text,
        pharm_form,
        whodd_c_link_korea_version_id,
        entity_id
    );

