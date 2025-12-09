-- liquibase formatted sql
-- changeset HALODB:1764246590793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hlgt_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hlgt_pref_term_delete_log.sql:null:9cf917bfc3e48ed97b33d8328b059a342b834ce3:create

grant delete on halodb.vw_meddra_hlgt_pref_term_delete_log to halo;

grant insert on halodb.vw_meddra_hlgt_pref_term_delete_log to halo;

grant select on halodb.vw_meddra_hlgt_pref_term_delete_log to halo with grant option;

grant select on halodb.vw_meddra_hlgt_pref_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_hlgt_pref_term_delete_log to halo;

