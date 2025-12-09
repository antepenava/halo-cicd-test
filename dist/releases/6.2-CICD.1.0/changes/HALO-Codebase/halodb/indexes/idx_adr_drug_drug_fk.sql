-- liquibase formatted sql
-- changeset HALODB:1764329100407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_drug_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_drug_fk.sql:null:2bc8061797311f67cb5a1535de6a259f9d6b1240:create

create index halodb.idx_adr_drug_drug_fk on
    halodb.gom_e2br3_g_k_4_r (
        product_id
    );

