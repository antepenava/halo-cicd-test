-- liquibase formatted sql
-- changeset HALODB:1764329096743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_master_metadata_parent.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_master_metadata_parent.sql:null:d5b567692b7585042cfa02341688ea8d92d4fb4f:create

create index halodb.gom_master_metadata_parent on
    halodb.gom_master_metadata (
        parent_id
    );

