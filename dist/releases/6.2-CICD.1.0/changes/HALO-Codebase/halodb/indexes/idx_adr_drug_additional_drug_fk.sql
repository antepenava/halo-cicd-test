-- liquibase formatted sql
-- changeset HALODB:1764329100160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_additional_drug_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_additional_drug_fk.sql:null:e041e7ba08401bb44063432ffd62efb526e424fe:create

create index halodb.idx_adr_drug_additional_drug_fk on
    halodb.gom_e2br3_g_k_10_r (
        product_id
    );

