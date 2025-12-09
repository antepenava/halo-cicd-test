-- liquibase formatted sql
-- changeset HALODB:1764329284251 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_type_e.sql:null:6d9ef85b8ac6683721d5f0470dc38f9c1c86526e:create

create index halodb.idx_whodd_sdg_cd_type_e on
    halodb.whodd_sdg_cd (
        cd_type,
        entity_id
    );

