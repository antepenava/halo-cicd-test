-- liquibase formatted sql
-- changeset HALODB:1764329100593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_fda1_drug_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_fda1_drug_fk.sql:null:397b89eb1f1402ea8fdc9920fd0827fe33b2c558:create

create index halodb.idx_adr_drug_fda1_drug_fk on
    halodb.gom_e2bfda_b_4_k_20 (
        product_id
    );

