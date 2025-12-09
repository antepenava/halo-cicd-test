-- liquibase formatted sql
-- changeset HALODB:1764329115788 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_last_modified_date.sql:null:b9d898e84bd4d2da975b4dee6f3034a9de68f6b1:create

create index halodb.idx_gom_e2bfda_b_4_k_20_last_modified_date on
    halodb.gom_e2bfda_b_4_k_20 (
        last_modified_date
    );

