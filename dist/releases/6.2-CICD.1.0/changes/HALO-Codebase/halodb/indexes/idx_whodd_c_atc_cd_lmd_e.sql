-- liquibase formatted sql
-- changeset HALODB:1764329261750 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_lmd_e.sql:null:9b46a1c83511aa5e0302d0856b6dc2458e5c21fe:create

create index halodb.idx_whodd_c_atc_cd_lmd_e on
    halodb.whodd_c_atc_cd (
        last_modified_date,
        entity_id
    );

