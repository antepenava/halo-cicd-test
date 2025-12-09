-- liquibase formatted sql
-- changeset HALODB:1764329285709 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_grpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_grpid_ver_e.sql:null:756cadaeecb264233798c4f939d39b5a94c2edda:create

create unique index halodb.idx_whodd_sdg_grpid_ver_e on
    halodb.whodd_sdg (
        group_id,
        whodd_sdg_version_id,
        entity_id
    );

