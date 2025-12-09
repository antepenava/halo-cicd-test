-- liquibase formatted sql
-- changeset HALODB:1764329284129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_id_pk.sql:null:22f5c7a2d296a3cdf885fffac9c3c344b93ed850:create

create unique index halodb.idx_whodd_sdg_cd_id_pk on
    halodb.whodd_sdg_cd (
        whodd_sdg_cd_id
    );

