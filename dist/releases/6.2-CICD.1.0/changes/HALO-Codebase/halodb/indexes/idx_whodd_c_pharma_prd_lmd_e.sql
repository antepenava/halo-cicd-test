-- liquibase formatted sql
-- changeset HALODB:1764329272726 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prd_lmd_e.sql:null:87bbd3e1efe81003d568af736f1c24b53cb55939:create

create index halodb.idx_whodd_c_pharma_prd_lmd_e on
    halodb.whodd_c_pharma_prod (
        last_modified_date,
        entity_id
    );

