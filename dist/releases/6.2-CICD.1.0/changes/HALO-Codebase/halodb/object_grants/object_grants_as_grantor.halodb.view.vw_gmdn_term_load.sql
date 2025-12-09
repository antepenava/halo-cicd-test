-- liquibase formatted sql
-- changeset HALODB:1764246573630 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_term_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_term_load.sql:null:68c6d4ba2a767bf73fc0a8044772a1e2c07fad17:create

grant delete on halodb.vw_gmdn_term_load to halo;

grant insert on halodb.vw_gmdn_term_load to halo;

grant select on halodb.vw_gmdn_term_load to halo with grant option;

grant select on halodb.vw_gmdn_term_load to interface_datamart with grant option;

grant update on halodb.vw_gmdn_term_load to halo;

