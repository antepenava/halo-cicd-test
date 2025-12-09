-- liquibase formatted sql
-- changeset HALODB:1764329168228 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_release_file_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_release_file_type_e.sql:null:08c5cb597972897287a0f19db78c3a4bb278f48b:create

create index halodb.idx_idf_drug_jp_release_file_type_e on
    halodb.idf_drug_jp (
        release_file_type,
        entity_id
    );

