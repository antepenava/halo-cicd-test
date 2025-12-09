-- liquibase formatted sql
-- changeset HALODB:1764329268653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_kr_mpid_mpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_kr_mpid_mpid_ver_e.sql:null:9bb99f60ed3fd96cc3c7f67c31657ce63bbc4462:create

create index halodb.idx_whodd_c_link_kr_mpid_mpid_ver_e on
    halodb.whodd_c_link_korea_mpid (
        med_prod_id,
        whodd_c_link_korea_version_id,
        entity_id
    );

