-- liquibase formatted sql
-- changeset HALODB:1764329283931 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_atc_preferred_cd_whodd_sdg_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_atc_preferred_cd_whodd_sdg_new_version_id_e.sql:null:578e3bedd2ef3dfe7348c49a0c427928fb4206ec:create

create index halodb.idx_whodd_sdg_atc_preferred_cd_whodd_sdg_new_version_id_e on
    halodb.whodd_sdg_atc_preferred_cd (
        whodd_sdg_new_version_id,
        entity_id
    );

