-- liquibase formatted sql
-- changeset HALODB:1764329143494 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_entity_id.sql:null:f182914c2e7d195b2aaa26456a0edf9dd053cc9c:create

create index halodb.idx_gom_study_entity_id on
    halodb.gom_study (
        entity_id
    );

