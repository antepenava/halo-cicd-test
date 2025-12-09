-- liquibase formatted sql
-- changeset HALODB:1764329284002 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_whodd_sdg_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_whodd_sdg_old_version_id_e.sql:null:7f6dab32de6d74be6e123416dee4f7197bfbd7be:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_atc_preferred_cd (
        whodd_sdg_old_version_id,
        entity_id
    );

