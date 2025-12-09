-- liquibase formatted sql
-- changeset HALODB:1764329286762 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_version_pk.sql:null:0ba11f678fcd7a30dac33257ea07ff035d4de086:create

create unique index halodb.idx_whodd_sdg_version_pk on
    halodb.whodd_sdg_version (
        whodd_sdg_version_id
    );

