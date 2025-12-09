-- liquibase formatted sql
-- changeset HALODB:1764329099878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_notifications_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_notifications_id.sql:null:6fa22b8ed1575ee291a5b0f7b9c45ad2faeb2e78:create

create index halodb.gom_wf_task_notifications_id on
    halodb.gom_wf_task_notifications (
        id
    );

