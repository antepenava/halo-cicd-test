-- liquibase formatted sql
-- changeset HALODB:1764329280455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_drug_code_e.sql:null:931aaf04c44d491a7ac5dc20ee084e304d06f8bc:create

create index halodb.idx_whodd_crt_jp_generic_names_cd_drug_code_e on
    halodb.whodd_crt_jp_generic_names_cd (
        drug_code,
        entity_id
    );

