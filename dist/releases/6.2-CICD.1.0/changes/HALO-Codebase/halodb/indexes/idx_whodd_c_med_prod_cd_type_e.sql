-- liquibase formatted sql
-- changeset HALODB:1764329269160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_type_e.sql:null:b2dbfdb95bcdd334cdaa19a53d9fefe3d0b7593b:create

create index halodb.idx_whodd_c_med_prod_cd_type_e on
    halodb.whodd_c_med_prod_cd (
        cd_type,
        entity_id
    );

