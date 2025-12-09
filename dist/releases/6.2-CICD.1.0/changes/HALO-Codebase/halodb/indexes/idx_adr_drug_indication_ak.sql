-- liquibase formatted sql
-- changeset HALODB:1764329100657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_indication_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_indication_ak.sql:null:a372de99b06e0e3ca6c61532989a0c18d5234a75:create

create index halodb.idx_adr_drug_indication_ak on
    halodb.gom_e2br3_g_k_7_r (
        master_id,
        revision,
        product_id
    );

