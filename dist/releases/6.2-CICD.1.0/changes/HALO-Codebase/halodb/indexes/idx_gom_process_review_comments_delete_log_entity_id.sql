-- liquibase formatted sql
-- changeset HALODB:1764329138818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_review_comments_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_review_comments_delete_log_entity_id.sql:null:b39db087daf7e278efa864e023532dd071c14c55:create

create index halodb.idx_gom_process_review_comments_delete_log_entity_id on
    halodb.gom_process_review_comments_delete_log (
        entity_id
    );

