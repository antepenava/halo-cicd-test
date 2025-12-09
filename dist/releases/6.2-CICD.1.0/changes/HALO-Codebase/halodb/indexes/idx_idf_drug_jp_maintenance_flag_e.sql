-- liquibase formatted sql
-- changeset HALODB:1764329168130 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_maintenance_flag_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_maintenance_flag_e.sql:null:4a0a4a347171c5a9cfce0e541e4fc658d8fc49f1:create

create index halodb.idx_idf_drug_jp_maintenance_flag_e on
    halodb.idf_drug_jp (
        maintenance_flag,
        entity_id
    );

