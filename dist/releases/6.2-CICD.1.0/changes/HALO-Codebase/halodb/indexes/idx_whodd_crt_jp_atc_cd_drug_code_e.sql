-- liquibase formatted sql
-- changeset HALODB:1764329279691 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_drug_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_drug_code_e.sql:null:40859fa442e68d364c1d8771cf761a6c47791d6b:create

create index halodb.idx_whodd_crt_jp_atc_cd_drug_code_e on
    halodb.whodd_crt_jp_atc_cd (
        drug_code,
        entity_id
    );

