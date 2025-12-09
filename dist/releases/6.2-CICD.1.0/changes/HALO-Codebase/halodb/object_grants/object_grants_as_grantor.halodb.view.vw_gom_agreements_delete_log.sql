-- liquibase formatted sql
-- changeset HALODB:1764246574019 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_agreements_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_agreements_delete_log.sql:null:824af649a75845475971bd420673cbf9481de8d3:create

grant delete on halodb.vw_gom_agreements_delete_log to halo;

grant insert on halodb.vw_gom_agreements_delete_log to halo;

grant select on halodb.vw_gom_agreements_delete_log to halo with grant option;

grant select on halodb.vw_gom_agreements_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_agreements_delete_log to halo;

