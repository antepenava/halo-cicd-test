-- liquibase formatted sql
-- changeset HALODB:1764329167714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_maintenance_time_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_maintenance_time_e.sql:null:9055c5532c09b8a7425d8915aa4e4ebfbeadb444:create

create index halodb.idx_idf_drug_en_maintenance_time_e on
    halodb.idf_drug_en (
        maintenance_time,
        entity_id
    );

