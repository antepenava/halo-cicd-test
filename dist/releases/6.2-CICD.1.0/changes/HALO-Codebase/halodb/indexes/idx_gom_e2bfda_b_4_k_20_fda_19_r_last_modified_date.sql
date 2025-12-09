-- liquibase formatted sql
-- changeset HALODB:1764329115725 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_last_modified_date.sql:null:1ea3e9b6ffabfa54915c0aadafd363ce60b600be:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_last_modified_date on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r (
        last_modified_date
    );

