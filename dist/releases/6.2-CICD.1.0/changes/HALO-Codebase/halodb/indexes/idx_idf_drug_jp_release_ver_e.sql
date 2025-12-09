-- liquibase formatted sql
-- changeset HALODB:1764329168279 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_jp_release_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_jp_release_ver_e.sql:null:3888de288f07b3feb07bf9362fb9983d7b402788:create

create index halodb.idx_idf_drug_jp_release_ver_e on
    halodb.idf_drug_jp (
        release_version,
        entity_id
    );

