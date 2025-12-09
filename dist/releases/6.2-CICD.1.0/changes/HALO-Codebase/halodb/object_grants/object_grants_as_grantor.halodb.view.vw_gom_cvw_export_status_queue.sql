-- liquibase formatted sql
-- changeset HALODB:1764246575142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_cvw_export_status_queue.sql:null:eb6e8eb9964ac0e721978fdfe1c9d964c515d141:create

grant delete on halodb.vw_gom_cvw_export_status_queue to halo;

grant insert on halodb.vw_gom_cvw_export_status_queue to halo;

grant select on halodb.vw_gom_cvw_export_status_queue to halo with grant option;

grant select on halodb.vw_gom_cvw_export_status_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_cvw_export_status_queue to halo;

