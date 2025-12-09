-- liquibase formatted sql
-- changeset HALODB:1764329100340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_dosage_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_dosage_ak.sql:null:993fb1369d2056c97fd5e07a35f17cd346c08cc0:create

create index halodb.idx_adr_drug_dosage_ak on
    halodb.gom_e2br3_g_k_4_r (
        master_id,
        revision,
        product_id
    );

