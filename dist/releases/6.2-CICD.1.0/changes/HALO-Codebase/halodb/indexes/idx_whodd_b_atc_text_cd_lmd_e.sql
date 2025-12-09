-- liquibase formatted sql
-- changeset HALODB:1764329254441 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_lmd_e.sql:null:bcca36db86bcf452ac763a4fa5ba1ec0e2813b65:create

create index halodb.idx_whodd_b_atc_text_cd_lmd_e on
    halodb.whodd_b_atc_text_cd (
        last_modified_date,
        entity_id
    );

