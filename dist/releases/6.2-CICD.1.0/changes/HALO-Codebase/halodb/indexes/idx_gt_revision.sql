-- liquibase formatted sql
-- changeset HALODB:1764329151480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gt_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gt_revision.sql:null:9459526918e3842e48ee6392ec09dafff4d7404b:create

create index halodb.idx_gt_revision on
    halodb.gom_therapy (
        revision
    );

