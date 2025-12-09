-- liquibase formatted sql
-- changeset HALODB:1764246602870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_thg_grp_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_thg_grp_cd.sql:null:1de279b66b8586f4459fb57438d52986558ba9fa:create

grant delete on halodb.vw_whodd_c_thg_grp_cd to halo;

grant insert on halodb.vw_whodd_c_thg_grp_cd to halo;

grant select on halodb.vw_whodd_c_thg_grp_cd to halo;

grant select on halodb.vw_whodd_c_thg_grp_cd to interface_datamart;

grant update on halodb.vw_whodd_c_thg_grp_cd to halo;

