-- liquibase formatted sql
-- changeset HALODB:1764246592517 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_synonym_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_synonym_delete_log.sql:null:6e7d1bf8f771f76bb80780891bc56a7066bfead0:create

grant delete on halodb.vw_meddra_synonym_delete_log to halo;

grant insert on halodb.vw_meddra_synonym_delete_log to halo;

grant select on halodb.vw_meddra_synonym_delete_log to halo with grant option;

grant select on halodb.vw_meddra_synonym_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_synonym_delete_log to halo;

