-- liquibase formatted sql
-- changeset HALODB:1764329100531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_fda19_drug_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_fda19_drug_fk.sql:null:5345e1032961119c204ccd0f45b217eaa62dde9c:create

create index halodb.idx_adr_drug_fda19_drug_fk on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r (
        product_id
    );

