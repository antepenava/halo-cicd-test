-- liquibase formatted sql
-- changeset HALODB:1764329285890 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_pargrpid_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_pargrpid_ver_e.sql:null:50a4d3066621aa08e5832143147afdc667696844:create

create index halodb.idx_whodd_sdg_pargrpid_ver_e on
    halodb.whodd_sdg (
        parent_group_id,
        whodd_sdg_version_id,
        entity_id
    );

