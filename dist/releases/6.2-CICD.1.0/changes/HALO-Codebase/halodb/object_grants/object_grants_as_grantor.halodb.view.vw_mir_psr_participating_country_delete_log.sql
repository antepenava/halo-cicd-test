-- liquibase formatted sql
-- changeset HALODB:1764246595496 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr_participating_country_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr_participating_country_delete_log.sql:null:30ecd25843fffed06ba1baddc6fd469065af6456:create

grant delete on halodb.vw_mir_psr_participating_country_delete_log to halo;

grant insert on halodb.vw_mir_psr_participating_country_delete_log to halo;

grant select on halodb.vw_mir_psr_participating_country_delete_log to halo with grant option;

grant select on halodb.vw_mir_psr_participating_country_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_psr_participating_country_delete_log to halo;

