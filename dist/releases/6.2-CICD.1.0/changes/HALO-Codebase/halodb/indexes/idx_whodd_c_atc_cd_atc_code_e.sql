-- liquibase formatted sql
-- changeset HALODB:1764329261624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_atc_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_atc_code_e.sql:null:a9f7b2cbfae1a1f2cc8aaaa799369dfaa44bc392:create

create index halodb.idx_whodd_c_atc_cd_atc_code_e on
    halodb.whodd_c_atc_cd (
        atc_code,
        entity_id
    );

