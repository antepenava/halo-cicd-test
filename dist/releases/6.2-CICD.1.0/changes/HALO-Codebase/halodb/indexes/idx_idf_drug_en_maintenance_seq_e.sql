-- liquibase formatted sql
-- changeset HALODB:1764329167673 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_maintenance_seq_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_maintenance_seq_e.sql:null:72684077384beb6a30d2b9bfcca03fcc184e7284:create

create index halodb.idx_idf_drug_en_maintenance_seq_e on
    halodb.idf_drug_en (
        maintenance_seq,
        entity_id
    );

