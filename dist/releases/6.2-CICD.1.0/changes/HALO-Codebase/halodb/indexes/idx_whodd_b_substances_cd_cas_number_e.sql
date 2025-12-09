-- liquibase formatted sql
-- changeset HALODB:1764329260896 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_cas_number_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_cas_number_e.sql:null:7dcf012a5fa817351600c24cf32ed39e3ad6a268:create

create index halodb.idx_whodd_b_substances_cd_cas_number_e on
    halodb.whodd_b_substances_cd (
        cas_number,
        entity_id
    );

