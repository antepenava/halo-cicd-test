-- liquibase formatted sql
-- changeset HALODB:1764329278489 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_id_pk.sql:null:f04b375fb54640d9a226edefe001c443025abf52:create

create unique index halodb.idx_whodd_c_unit_x_cd_id_pk on
    halodb.whodd_c_unit_x_cd (
        whodd_c_unit_x_cd_id
    );

