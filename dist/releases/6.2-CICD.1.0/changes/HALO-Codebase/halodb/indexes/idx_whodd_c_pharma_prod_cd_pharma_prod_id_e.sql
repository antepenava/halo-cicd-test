-- liquibase formatted sql
-- changeset HALODB:1764329273063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_pharma_prod_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_pharma_prod_id_e.sql:null:e998220abd84c337becb6147dc4effbe1d29af0f:create

create index halodb.idx_whodd_c_pharma_prod_cd_pharma_prod_id_e on
    halodb.whodd_c_pharma_prod_cd (
        pharma_prod_id,
        entity_id
    );

