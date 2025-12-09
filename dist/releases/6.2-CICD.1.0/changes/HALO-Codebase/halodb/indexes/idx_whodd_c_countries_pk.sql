-- liquibase formatted sql
-- changeset HALODB:1764329262843 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_pk.sql:null:f3c23c900ec8d6533095685dfcf58c97dfd62a17:create

create unique index halodb.idx_whodd_c_countries_pk on
    halodb.whodd_c_countries (
        whodd_c_countries_id
    );

