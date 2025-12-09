-- liquibase formatted sql
-- changeset HALODB:1764329277891 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_type_e.sql:null:895efe47ecaf2c24ec71f548e2f29e5d48076848:create

create index halodb.idx_whodd_c_unit_l_cd_type_e on
    halodb.whodd_c_unit_l_cd (
        cd_type,
        entity_id
    );

