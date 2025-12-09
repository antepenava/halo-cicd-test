-- liquibase formatted sql
-- changeset HALODB:1764329283735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_id_pk.sql:null:dbfa19b50e7cc79ad430a72e65e8b00ec1b38021:create

create unique index halodb.idx_whodd_sdg_atc_preferred_cd_id_pk on
    halodb.whodd_sdg_atc_preferred_cd (
        whodd_sdg_atc_preferred_cd_id
    );

