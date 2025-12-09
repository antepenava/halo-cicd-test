-- liquibase formatted sql
-- changeset HALODB:1764329167265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_maintenance_flag_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_maintenance_flag_e.sql:null:dde8e196f4be194e3df0564ad7dd4f5cd15d9375:create

create index halodb.idx_idf_drug_comb_maintenance_flag_e on
    halodb.idf_drug_combined (
        maintenance_flag,
        entity_id
    );

