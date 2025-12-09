-- liquibase formatted sql
-- changeset HALODB:1764329267906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_version_pk.sql:null:0705c1bebcdc57a09d6926d9a32ff313096e12fb:create

create unique index halodb.idx_whodd_c_link_korea_version_pk on
    halodb.whodd_c_link_korea_version (
        whodd_c_link_korea_version_id
    );

