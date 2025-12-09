-- liquibase formatted sql
-- changeset HALODB:1764329167622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_maintenance_flag_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_maintenance_flag_e.sql:null:5e2686cf6d3f8f0c47436ba24faea171648540e4:create

create index halodb.idx_idf_drug_en_maintenance_flag_e on
    halodb.idf_drug_en (
        maintenance_flag,
        entity_id
    );

