-- liquibase formatted sql
-- changeset HALODB:1764246594623 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_mfr_investigation_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_mfr_investigation_delete_log.sql:null:f257e354e2f25932ef63c702979bb21e748bea85:create

grant delete on halodb.vw_mir_mfr_investigation_delete_log to halo;

grant insert on halodb.vw_mir_mfr_investigation_delete_log to halo;

grant select on halodb.vw_mir_mfr_investigation_delete_log to halo with grant option;

grant select on halodb.vw_mir_mfr_investigation_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_mfr_investigation_delete_log to halo;

