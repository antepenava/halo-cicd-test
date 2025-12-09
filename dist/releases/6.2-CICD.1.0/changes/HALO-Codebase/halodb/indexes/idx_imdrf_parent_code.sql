-- liquibase formatted sql
-- changeset HALODB:1764329170811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_parent_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_parent_code.sql:null:74d33739990af91b361c82345bf4a27d0f05ba87:create

create index halodb.idx_imdrf_parent_code on
    halodb.imdrf (
        entity_id,
        parent_code
    );

