-- liquibase formatted sql
-- changeset HALODB:1764329262258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_pk.sql:null:1513cd476fe14f88e067ea98d2e6020cc49f38b6:create

create unique index halodb.idx_whodd_c_atc_pk on
    halodb.whodd_c_atc (
        whodd_c_atc_id
    );

