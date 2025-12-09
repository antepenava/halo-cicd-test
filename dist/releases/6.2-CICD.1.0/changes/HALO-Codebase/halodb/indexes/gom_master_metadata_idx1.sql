-- liquibase formatted sql
-- changeset HALODB:1764329096681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_master_metadata_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_master_metadata_idx1.sql:null:68682928a95c009eb3e9644342271863c9ec492b:create

create index halodb.gom_master_metadata_idx1 on
    halodb.gom_master_metadata (
        master_id,
        master_revision,
        seq1,
        seq2
    );

