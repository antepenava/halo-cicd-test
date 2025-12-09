-- liquibase formatted sql
-- changeset HALODB:1764246593189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_distrib_country_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_distrib_country_delete_log.sql:null:50e271a1b2b0a2a8a9552033b487164c69966f4a:create

grant delete on halodb.vw_mir_dev_distrib_country_delete_log to halo;

grant insert on halodb.vw_mir_dev_distrib_country_delete_log to halo;

grant select on halodb.vw_mir_dev_distrib_country_delete_log to halo with grant option;

grant select on halodb.vw_mir_dev_distrib_country_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_distrib_country_delete_log to halo;

