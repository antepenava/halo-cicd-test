-- liquibase formatted sql
-- changeset HALODB:1764329267774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_old_version_id_e.sql:null:bc61d8a255aa59057566d43f919044594571a9ba:create

create index halodb.idx_whodd_c_link_korea_mpid_cd_whodd_c_link_korea_old_version_id_e on
    halodb.whodd_c_link_korea_mpid_cd (
        whodd_c_link_korea_old_version_id,
        entity_id
    );

