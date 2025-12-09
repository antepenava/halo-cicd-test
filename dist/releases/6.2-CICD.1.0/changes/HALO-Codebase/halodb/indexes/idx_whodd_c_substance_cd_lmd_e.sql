-- liquibase formatted sql
-- changeset HALODB:1764329276085 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_lmd_e.sql:null:dee61047822216cc2a702805d5ea1b0fcbb0a086:create

create index halodb.idx_whodd_c_substance_cd_lmd_e on
    halodb.whodd_c_substance_cd (
        last_modified_date,
        entity_id
    );

