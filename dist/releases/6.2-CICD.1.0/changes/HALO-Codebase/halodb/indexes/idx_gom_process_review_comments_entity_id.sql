-- liquibase formatted sql
-- changeset HALODB:1764329138983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_entity_id.sql:null:f614cfc082fb01251f2a3f078c0e24959d07e00b:create

create index halodb.idx_gom_process_review_comments_entity_id on
    halodb.gom_process_review_comments (
        entity_id
    );

