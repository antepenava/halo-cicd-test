-- liquibase formatted sql
-- changeset HALODB:1764329168176 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_maintenance_seq_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_maintenance_seq_e.sql:null:cb1fb732667bc464c48e2108ea397f180d884f39:create

create index halodb.idx_idf_drug_jp_maintenance_seq_e on
    halodb.idf_drug_jp (
        maintenance_seq,
        entity_id
    );

