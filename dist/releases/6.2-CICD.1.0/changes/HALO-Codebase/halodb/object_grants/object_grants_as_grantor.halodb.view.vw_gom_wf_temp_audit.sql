-- liquibase formatted sql
-- changeset HALODB:1764246585202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_temp_audit.sql:null:44066b1e279642415de09be9c8a9fdbfafe5408a:create

grant delete on halodb.vw_gom_wf_temp_audit to halo;

grant insert on halodb.vw_gom_wf_temp_audit to halo;

grant select on halodb.vw_gom_wf_temp_audit to halo with grant option;

grant select on halodb.vw_gom_wf_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_temp_audit to halo;

