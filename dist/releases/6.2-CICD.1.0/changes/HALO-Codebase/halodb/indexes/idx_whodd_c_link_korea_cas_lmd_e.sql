-- liquibase formatted sql
-- changeset HALODB:1764329267093 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_lmd_e.sql:null:d3cdfd3f51af59bbe83117dacd2df2694c11e9f7:create

create index halodb.idx_whodd_c_link_korea_cas_lmd_e on
    halodb.whodd_c_link_korea_cas (
        last_modified_date,
        entity_id
    );

