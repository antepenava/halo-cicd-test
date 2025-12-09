-- liquibase formatted sql
-- changeset HALODB:1764329256745 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_ref_code_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_ref_code_lang_e.sql:null:47ecac0c1205450d16ef8b1c75b7579037ba85fe:create

create index halodb.idx_whodd_b_dsource_ref_code_lang_e on
    halodb.whodd_b_dsource (
        reference_code,
        language_code,
        entity_id
    );

