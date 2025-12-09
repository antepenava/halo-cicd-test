-- liquibase formatted sql
-- changeset HALODB:1764329274236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_prod_type_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_prod_type_cd_id_pk.sql:null:e6e26bd23998c55713581f6fe5efe7821b039ce2:create

create unique index halodb.idx_whodd_c_prod_type_cd_id_pk on
    halodb.whodd_c_prod_type_cd (
        whodd_c_prod_type_cd_id
    );

