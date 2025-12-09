-- liquibase formatted sql
-- changeset HALODB:1764329285109 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_content_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_content_cd_id_pk.sql:null:467a6ef4806fe787fac3066fe3f64a0bb8bc9925:create

create unique index halodb.idx_whodd_sdg_content_cd_id_pk on
    halodb.whodd_sdg_content_cd (
        whodd_sdg_content_cd_id
    );

