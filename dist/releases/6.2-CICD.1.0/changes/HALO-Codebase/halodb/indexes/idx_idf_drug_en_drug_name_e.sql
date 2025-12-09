-- liquibase formatted sql
-- changeset HALODB:1764329167518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_en_drug_name_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_en_drug_name_e.sql:null:c492ab4c40772b2b54f416e419f6ae4477dea7d5:create

create index halodb.idx_idf_drug_en_drug_name_e on
    halodb.idf_drug_en (
        drug_name,
        entity_id
    );

