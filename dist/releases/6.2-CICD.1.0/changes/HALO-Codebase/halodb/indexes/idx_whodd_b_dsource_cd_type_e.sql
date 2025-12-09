-- liquibase formatted sql
-- changeset HALODB:1764329256539 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsource_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsource_cd_type_e.sql:null:f9b25b26ef7e393475ad8bdb53f21c3f751a1466:create

create index halodb.idx_whodd_b_dsource_cd_type_e on
    halodb.whodd_b_dsource_cd (
        cd_type,
        entity_id
    );

