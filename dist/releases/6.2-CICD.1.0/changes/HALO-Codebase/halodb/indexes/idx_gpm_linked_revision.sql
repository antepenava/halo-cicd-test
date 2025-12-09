-- liquibase formatted sql
-- changeset HALODB:1764329150303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_linked_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_linked_revision.sql:null:ca263d857b4ec97f17c6cac4be56ac04c119c3de:create

create index halodb.idx_gpm_linked_revision on
    halodb.gom_process_master_linked_records (
        linked_revision
    );

