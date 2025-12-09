-- liquibase formatted sql
-- changeset HALODB:1764329253650 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_pk.sql:null:4175757e7a3fcb5ae3a5f0910561e0035f515099:create

create unique index halodb.idx_whodd_b_atc_clas_pk on
    halodb.whodd_b_atc_classification (
        whodd_b_atc_classification_id
    );

