-- liquibase formatted sql
-- changeset HALODB:1764246602832 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_thg_grp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_thg_grp.sql:null:6b0bbb2cc1028e7d15bcdce5fe1e1681935e484b:create

grant delete on halodb.vw_whodd_c_thg_grp to halo;

grant insert on halodb.vw_whodd_c_thg_grp to halo;

grant select on halodb.vw_whodd_c_thg_grp to halo with grant option;

grant select on halodb.vw_whodd_c_thg_grp to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_thg_grp to halo;

