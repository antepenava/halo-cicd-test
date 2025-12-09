-- liquibase formatted sql
-- changeset HALODB:1764329100723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_indication_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_indication_fk.sql:null:82551e013d22b449bea6a1e85175e0924d9ae480:create

create index halodb.idx_adr_drug_indication_fk on
    halodb.gom_e2br3_g_k_7_r (
        product_id
    );

