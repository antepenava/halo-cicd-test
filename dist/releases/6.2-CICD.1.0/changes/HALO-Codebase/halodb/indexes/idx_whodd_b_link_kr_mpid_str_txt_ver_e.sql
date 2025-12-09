-- liquibase formatted sql
-- changeset HALODB:1764329259608 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_str_txt_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_str_txt_ver_e.sql:null:2e5dc21902b732db072bbe1ec0accdfe162f9e09:create

create index halodb.idx_whodd_b_link_kr_mpid_str_txt_ver_e on
    halodb.whodd_b_link_korea_mpid (
        strength_text,
        whodd_b_link_korea_version_id,
        entity_id
    );

