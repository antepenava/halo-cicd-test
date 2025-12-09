-- liquibase formatted sql
-- changeset HALODB:1764329272965 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_id_pk.sql:null:fc0267f05749173b7b564e2a39a41b8398393f11:create

create unique index halodb.idx_whodd_c_pharma_prod_cd_id_pk on
    halodb.whodd_c_pharma_prod_cd (
        whodd_c_pharma_prod_cd_id
    );

