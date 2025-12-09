-- liquibase formatted sql
-- changeset HALODB:1764329278295 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_pk.sql:null:4b4a2c89089a16ef24cec89f4f9c1e831d84f818:create

create unique index halodb.idx_whodd_c_unit_l_pk on
    halodb.whodd_c_unit_l (
        whodd_c_unit_l_id
    );

