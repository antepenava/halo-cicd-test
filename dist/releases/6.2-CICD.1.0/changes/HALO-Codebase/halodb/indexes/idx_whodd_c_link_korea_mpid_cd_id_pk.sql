-- liquibase formatted sql
-- changeset HALODB:1764329267407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_mpid_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_mpid_cd_id_pk.sql:null:b8cc0e98665a86f0358d8ac9c82326c4dc4109ab:create

create unique index halodb.idx_whodd_c_link_korea_mpid_cd_id_pk on
    halodb.whodd_c_link_korea_mpid_cd (
        whodd_c_link_korea_mpid_cd_id
    );

