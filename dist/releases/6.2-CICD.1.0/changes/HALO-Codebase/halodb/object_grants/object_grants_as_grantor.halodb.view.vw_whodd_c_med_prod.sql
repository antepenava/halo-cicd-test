-- liquibase formatted sql
-- changeset HALODB:1764246602177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod.sql:null:fcacce541ef70813f8be2014173e0157608075ea:create

grant delete on halodb.vw_whodd_c_med_prod to halo;

grant insert on halodb.vw_whodd_c_med_prod to halo;

grant select on halodb.vw_whodd_c_med_prod to halo with grant option;

grant select on halodb.vw_whodd_c_med_prod to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_med_prod to halo;

