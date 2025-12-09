-- liquibase formatted sql
-- changeset HALODB:1764329286031 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_scope_lx_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_scope_lx_cd_id_pk.sql:null:0e3e39ad0ab12effb94c086e065a59ee39576029:create

create unique index halodb.idx_whodd_sdg_scope_lx_cd_id_pk on
    halodb.whodd_sdg_scope_lx_cd (
        whodd_sdg_scope_lx_cd_id
    );

