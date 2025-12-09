-- liquibase formatted sql
-- changeset HALODB:1764329167316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_maintenance_seq_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_maintenance_seq_e.sql:null:ac8da02f65c576657f5395574015ff7dd99898a1:create

create index halodb.idx_idf_drug_comb_maintenance_seq_e on
    halodb.idf_drug_combined (
        maintenance_seq,
        entity_id
    );

