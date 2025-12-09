-- liquibase formatted sql
-- changeset HALODB:1764329255133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_id_pk.sql:null:d86bbaf64c5b2301058261c3adc01cfb4ac88316:create

create unique index halodb.idx_whodd_b_countries_cd_id_pk on
    halodb.whodd_b_countries_cd (
        whodd_b_countries_cd_id
    );

