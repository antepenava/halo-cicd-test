-- liquibase formatted sql
-- changeset HALODB:1764329267714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_new_version_id_e.sql:null:92847399b1329020b2cbdfcc8a4357e300246491:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_new_version_id_e on
    halodb.whodd_c_link_korea_mpid_cd (
        whodd_c_link_korea_new_version_id,
        entity_id
    );

