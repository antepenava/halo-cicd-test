-- liquibase formatted sql
-- changeset HALODB:1764329279064 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_pk.sql:null:7d23282779940a45eee6285526622cda58c997ce:create

create unique index halodb.idx_whodd_c_unit_x_pk on
    halodb.whodd_c_unit_x (
        whodd_c_unit_x_id
    );

