-- liquibase formatted sql
-- changeset HALODB:1764329167216 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_lmd_e.sql:null:ef4e1ea32bec44676761f1566893918b67298ac5:create

create index halodb.idx_idf_drug_comb_lmd_e on
    halodb.idf_drug_combined (
        last_modified_date,
        entity_id
    );

