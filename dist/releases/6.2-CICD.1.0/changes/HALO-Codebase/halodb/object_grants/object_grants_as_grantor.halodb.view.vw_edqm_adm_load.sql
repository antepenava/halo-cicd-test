-- liquibase formatted sql
-- changeset HALODB:1764246573184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_edqm_adm_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_edqm_adm_load.sql:null:78c3a8205b6446db0efeb9ba72a6168527d43f5b:create

grant delete on halodb.vw_edqm_adm_load to halo;

grant insert on halodb.vw_edqm_adm_load to halo;

grant select on halodb.vw_edqm_adm_load to halo with grant option;

grant select on halodb.vw_edqm_adm_load to interface_datamart with grant option;

grant update on halodb.vw_edqm_adm_load to halo;

