-- liquibase formatted sql
-- changeset HALODB:1764329285636 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_grpid_pargrpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_grpid_pargrpid_ver_e.sql:null:c1b155151977196ec52ebde413ea73cd52e8d805:create

create unique index halodb.idx_whodd_sdg_grpid_pargrpid_ver_e on
    halodb.whodd_sdg (
        group_id,
        parent_group_id,
        whodd_sdg_version_id,
        entity_id
    );

