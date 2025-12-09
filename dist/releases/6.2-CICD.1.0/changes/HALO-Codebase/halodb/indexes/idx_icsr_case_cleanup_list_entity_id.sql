-- liquibase formatted sql
-- changeset HALODB:1764329166677 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_icsr_case_cleanup_list_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_icsr_case_cleanup_list_entity_id.sql:null:c4d83b1ef2b57bd38afef83a97a38c204fbf1ffe:create

create index halodb.idx_icsr_case_cleanup_list_entity_id on
    halodb.icsr_case_cleanup_list (
        entity_id
    );

