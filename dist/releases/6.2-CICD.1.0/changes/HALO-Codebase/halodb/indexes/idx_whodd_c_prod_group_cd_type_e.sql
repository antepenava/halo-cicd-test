-- liquibase formatted sql
-- changeset HALODB:1764329274069 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_group_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_group_cd_type_e.sql:null:e10f604e6c1e6e696f64a6e94a580ac925095605:create

create index halodb.idx_whodd_c_prod_group_cd_type_e on
    halodb.whodd_c_prod_group_cd (
        cd_type,
        entity_id
    );

