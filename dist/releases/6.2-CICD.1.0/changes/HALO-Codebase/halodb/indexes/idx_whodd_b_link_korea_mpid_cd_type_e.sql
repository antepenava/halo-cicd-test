-- liquibase formatted sql
-- changeset HALODB:1764329258384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_type_e.sql:null:ce5b2f2ab7c856f4d7ce868792582cbfb9bdff3c:create

create index halodb.idx_whodd_b_link_korea_mpid_cd_type_e on
    halodb.whodd_b_link_korea_mpid_cd (
        cd_type,
        entity_id
    );

