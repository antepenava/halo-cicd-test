-- liquibase formatted sql
-- changeset HALODB:1764329100886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_substance_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_substance_ak.sql:null:42bb8904c40a00cfe696434c593357e4db931ee9:create

create index halodb.idx_adr_drug_substance_ak on
    halodb.gom_e2br3_g_k_2_3_r (
        master_id,
        revision,
        product_id
    );

