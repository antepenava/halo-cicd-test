-- liquibase formatted sql
-- changeset HALODB:1764329261071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_substance_name_lang_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_substance_name_lang_code_e.sql:null:fec3ea8afd79f7ed3a9fcbccc61164d67a8fb34f:create

create index halodb.idx_whodd_b_substances_cd_substance_name_lang_code_e on
    halodb.whodd_b_substances_cd (
        substance_name_lang_code,
        entity_id
    );

