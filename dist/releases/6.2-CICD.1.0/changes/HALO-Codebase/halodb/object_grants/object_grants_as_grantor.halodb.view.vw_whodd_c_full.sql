-- liquibase formatted sql
-- changeset HALODB:1764246601920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_full.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_full.sql:null:9de1ef277ba7dd6463f39b7fa670e3121e63dafb:create

grant delete on halodb.vw_whodd_c_full to halo;

grant insert on halodb.vw_whodd_c_full to halo;

grant select on halodb.vw_whodd_c_full to halo with grant option;

grant select on halodb.vw_whodd_c_full to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_full to halo;

