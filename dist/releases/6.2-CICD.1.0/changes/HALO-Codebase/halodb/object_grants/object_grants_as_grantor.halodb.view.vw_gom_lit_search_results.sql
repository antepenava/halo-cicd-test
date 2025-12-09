-- liquibase formatted sql
-- changeset HALODB:1764246580312 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lit_search_results.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lit_search_results.sql:null:52273314a666af7c68dd294faadde2f6bacebdb7:create

grant delete on halodb.vw_gom_lit_search_results to halo;

grant insert on halodb.vw_gom_lit_search_results to halo;

grant select on halodb.vw_gom_lit_search_results to halo with grant option;

grant select on halodb.vw_gom_lit_search_results to interface_datamart with grant option;

grant update on halodb.vw_gom_lit_search_results to halo;

