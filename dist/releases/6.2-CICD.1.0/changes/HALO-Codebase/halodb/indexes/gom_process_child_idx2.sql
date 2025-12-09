-- liquibase formatted sql
-- changeset HALODB:1764329097391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_child_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_child_idx2.sql:null:5664cabd9db805a75492ae4f8f351520a9c17624:create

create index halodb.gom_process_child_idx2 on
    halodb.gom_process_child (
        child_id,
        child_revision
    );

