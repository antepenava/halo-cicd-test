-- liquibase formatted sql
-- changeset HALODB:1764329284314 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cd_whodd_sdg_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cd_whodd_sdg_new_version_id_e.sql:null:df5c07edaf296939fb543800950b5cb20c647e73:create

create index halodb.idx_whodd_sdg_cd_whodd_sdg_new_version_id_e on
    halodb.whodd_sdg_cd (
        whodd_sdg_new_version_id,
        entity_id
    );

