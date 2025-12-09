-- liquibase formatted sql
-- changeset HALODB:1764329148501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_notifications_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_notifications_last_modified_date.sql:null:438b0401fc70e77ca4dd61aeb27883d1b3b5bd8b:create

create index halodb.idx_gom_wf_task_notifications_last_modified_date on
    halodb.gom_wf_task_notifications (
        last_modified_date
    );

