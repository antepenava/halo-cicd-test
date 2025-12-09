-- liquibase formatted sql
-- changeset HALODB:1764246602713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_strength_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_strength_cd.sql:null:000afd0ef65fdb5c7eb57a78384a58262b6b3cd7:create

grant delete on halodb.vw_whodd_c_strength_cd to halo;

grant insert on halodb.vw_whodd_c_strength_cd to halo;

grant select on halodb.vw_whodd_c_strength_cd to halo;

grant select on halodb.vw_whodd_c_strength_cd to interface_datamart;

grant update on halodb.vw_whodd_c_strength_cd to halo;

