-- liquibase formatted sql
-- changeset HALODB:1764329279605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_atc_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_atc_code_e.sql:null:967aaaebbf0e8cf057a0037fcff4a06c322d08d1:create

create index halodb.idx_whodd_crt_jp_atc_cd_atc_code_e on
    halodb.whodd_crt_jp_atc_cd (
        atc_code,
        entity_id
    );

