-- liquibase formatted sql
-- changeset HALODB:1764246582047 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_crossref_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_crossref_temp_audit.sql:null:7e9bfbcf66564c72396badb86cfd0f3b4eb97606:create

grant delete on halodb.vw_gom_process_crossref_temp_audit to halo;

grant insert on halodb.vw_gom_process_crossref_temp_audit to halo;

grant select on halodb.vw_gom_process_crossref_temp_audit to halo with grant option;

grant select on halodb.vw_gom_process_crossref_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_process_crossref_temp_audit to halo;

