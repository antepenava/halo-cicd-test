-- liquibase formatted sql
-- changeset HALODB:1764329257923 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_cas_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_cas_cd_lmd_e.sql:null:6a547a98566c1c919b8db9769f15e70f827bc36a:create

create index halodb.idx_whodd_b_link_korea_cas_cd_lmd_e on
    halodb.whodd_b_link_korea_cas_cd (
        last_modified_date,
        entity_id
    );

