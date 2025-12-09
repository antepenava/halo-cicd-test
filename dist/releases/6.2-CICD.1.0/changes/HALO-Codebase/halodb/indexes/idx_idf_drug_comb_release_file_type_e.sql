-- liquibase formatted sql
-- changeset HALODB:1764329167362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_drug_comb_release_file_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_drug_comb_release_file_type_e.sql:null:f4ec921c399ad2c3579325212ebf79a27cb077b7:create

create index halodb.idx_idf_drug_comb_release_file_type_e on
    halodb.idf_drug_combined (
        release_file_type,
        entity_id
    );

