-- liquibase formatted sql
-- changeset HALODB:1764246576033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_duplicate_search_results.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_duplicate_search_results.sql:null:e3b4de1af05163e37fdaf66fe132f737dc3bd89b:create

grant delete on halodb.vw_gom_duplicate_search_results to halo;

grant insert on halodb.vw_gom_duplicate_search_results to halo;

grant select on halodb.vw_gom_duplicate_search_results to halo with grant option;

grant select on halodb.vw_gom_duplicate_search_results to interface_datamart with grant option;

grant update on halodb.vw_gom_duplicate_search_results to halo;

