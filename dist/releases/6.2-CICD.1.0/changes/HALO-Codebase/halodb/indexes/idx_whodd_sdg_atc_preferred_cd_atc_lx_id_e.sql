-- liquibase formatted sql
-- changeset HALODB:1764329283601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_atc_lx_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_atc_lx_id_e.sql:null:2ddb4b140914d55c246b5442d795d15cd2e1746b:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_atc_lx_id_e on
    halodb.whodd_sdg_atc_preferred_cd (
        atc_lx_id,
        entity_id
    );

