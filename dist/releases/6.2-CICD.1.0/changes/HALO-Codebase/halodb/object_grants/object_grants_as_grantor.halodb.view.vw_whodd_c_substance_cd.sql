-- liquibase formatted sql
-- changeset HALODB:1764246602793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_substance_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_substance_cd.sql:null:1360f882c40dd33d1ec551f172340a7748cb5253:create

grant delete on halodb.vw_whodd_c_substance_cd to halo;

grant insert on halodb.vw_whodd_c_substance_cd to halo;

grant select on halodb.vw_whodd_c_substance_cd to halo;

grant select on halodb.vw_whodd_c_substance_cd to interface_datamart;

grant update on halodb.vw_whodd_c_substance_cd to halo;

