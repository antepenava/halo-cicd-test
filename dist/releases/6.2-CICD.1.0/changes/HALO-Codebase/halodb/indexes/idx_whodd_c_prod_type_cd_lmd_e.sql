-- liquibase formatted sql
-- changeset HALODB:1764329274299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_lmd_e.sql:null:ab613c167eaa80438e386d3c05fb798d3a8f80fe:create

create index halodb.idx_whodd_c_prod_type_cd_lmd_e on
    halodb.whodd_c_prod_type_cd (
        last_modified_date,
        entity_id
    );

