-- liquibase formatted sql
-- changeset HALODB:1764329091878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_initial_reporter_info.sql:null:24a9bca83ab9ab41c62a7c2b8e2a5500c38c22d1:create

create unique index halodb.ak_mir_initial_reporter_info on
    halodb.mir_initial_reporter_info (
        master_id,
        revision,
        entity_id
    );

