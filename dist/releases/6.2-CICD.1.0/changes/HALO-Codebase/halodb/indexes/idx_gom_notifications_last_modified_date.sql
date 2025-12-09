-- liquibase formatted sql
-- changeset HALODB:1764329133544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_last_modified_date.sql:null:a536b1dad79f9c6308859803612da89255f3d1b9:create

create index halodb.idx_gom_notifications_last_modified_date on
    halodb.gom_notifications (
        last_modified_date
    );

