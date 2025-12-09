-- liquibase formatted sql
-- changeset HALODB:1764329266827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_lmd_e.sql:null:67fd4a65233f987be8fd2ca32def08d0492084c5:create

create index halodb.idx_whodd_c_link_korea_cas_cd_lmd_e on
    halodb.whodd_c_link_korea_cas_cd (
        last_modified_date,
        entity_id
    );

