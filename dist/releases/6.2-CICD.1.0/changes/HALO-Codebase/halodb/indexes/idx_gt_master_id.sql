-- liquibase formatted sql
-- changeset HALODB:1764329151425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gt_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gt_master_id.sql:null:aee83dbd2882a037c0aca0f9725e7efeb5456f2b:create

create index halodb.idx_gt_master_id on
    halodb.gom_therapy (
        master_id
    );

