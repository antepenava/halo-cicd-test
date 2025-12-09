-- liquibase formatted sql
-- changeset HALODB:1764329096926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_notifications_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_notifications_idx1.sql:null:c9fdaac6f226d0c9230b640f2b26a913ccf296d1:create

create index halodb.gom_notifications_idx1 on
    halodb.gom_notifications (
        master_id,
        master_revision
    );

