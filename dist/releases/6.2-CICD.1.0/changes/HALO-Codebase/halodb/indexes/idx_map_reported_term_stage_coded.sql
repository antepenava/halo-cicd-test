-- liquibase formatted sql
-- changeset HALODB:1764329172582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_stage_coded.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_stage_coded.sql:null:e670b3a45d3d49b6c41ed8a4185a53cb0f8f8eaf:create

create index halodb.idx_map_reported_term_stage_coded on
    halodb.map_reported_term (
        stage_coded
    );

