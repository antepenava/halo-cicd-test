-- liquibase formatted sql
-- changeset HALODB:1764329259433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_mah_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_mah_ver_e.sql:null:0160c7cd142ae364e37ce27292ee2318c324a753:create

create index halodb.idx_whodd_b_link_kr_mpid_mah_ver_e on
    halodb.whodd_b_link_korea_mpid (
        marketing_auth_holder,
        whodd_b_link_korea_version_id,
        entity_id
    );

