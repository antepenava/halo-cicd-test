-- liquibase formatted sql
-- changeset halodb:1764246564518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/halodb/comments/gom_cvw_export_status_queue.sql:null:a92aa40131b24c6e184654659dc6a50414e8f46c:create

comment on column halodb.gom_cvw_export_status_queue.status is
    '0 For fail and 1 for success';

