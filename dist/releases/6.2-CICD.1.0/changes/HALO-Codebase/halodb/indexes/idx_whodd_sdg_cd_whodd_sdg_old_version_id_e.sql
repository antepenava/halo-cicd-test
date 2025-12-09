-- liquibase formatted sql
-- changeset HALODB:1764329284385 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_whodd_sdg_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_whodd_sdg_old_version_id_e.sql:null:a97a956b3b55398f263dfbbf865c233b818d44c6:create

create index halodb.idx_whodd_sdg_cd_whodd_sdg_old_version_id_e on
    halodb.whodd_sdg_cd (
        whodd_sdg_old_version_id,
        entity_id
    );

