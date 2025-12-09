-- liquibase formatted sql
-- changeset HALODB:1764246591121 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_low_level_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_low_level_term_delete_log.sql:null:ae8e6cb9abe04ddba410cab2e4152e0295354d14:create

grant delete on halodb.vw_meddra_low_level_term_delete_log to halo;

grant insert on halodb.vw_meddra_low_level_term_delete_log to halo;

grant select on halodb.vw_meddra_low_level_term_delete_log to halo with grant option;

grant select on halodb.vw_meddra_low_level_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_low_level_term_delete_log to halo;

