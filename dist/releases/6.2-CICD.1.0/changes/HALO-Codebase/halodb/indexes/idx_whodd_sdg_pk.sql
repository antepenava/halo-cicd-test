-- liquibase formatted sql
-- changeset HALODB:1764329285960 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_pk.sql:null:b793a115c473b4b796be227ad0605252c96d158d:create

create unique index halodb.idx_whodd_sdg_pk on
    halodb.whodd_sdg (
        whodd_sdg_id
    );

