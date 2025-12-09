-- liquibase formatted sql
-- changeset HALODB:1764329100105 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_additional_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_additional_ak.sql:null:d40594e2235c636db3fe7a3c471376dbed7a20d1:create

create index halodb.idx_adr_drug_additional_ak on
    halodb.gom_e2br3_g_k_10_r (
        master_id,
        revision,
        product_id
    );

