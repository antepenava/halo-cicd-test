-- liquibase formatted sql
-- changeset HALODB:1764329262381 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_countries_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_countries_cd_id_pk.sql:null:23fdd2ffc3c5f406b2207f181eb639caf2b21a95:create

create unique index halodb.idx_whodd_c_countries_cd_id_pk on
    halodb.whodd_c_countries_cd (
        whodd_c_countries_cd_id
    );

