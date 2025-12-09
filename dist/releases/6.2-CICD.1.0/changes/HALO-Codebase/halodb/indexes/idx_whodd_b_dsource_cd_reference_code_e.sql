-- liquibase formatted sql
-- changeset HALODB:1764329256479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_reference_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_reference_code_e.sql:null:c5f35a40de6fa13ed688f128bc7750bb3d138a5f:create

create index halodb.idx_whodd_b_dsource_cd_reference_code_e on
    halodb.whodd_b_dsource_cd (
        reference_code,
        entity_id
    );

