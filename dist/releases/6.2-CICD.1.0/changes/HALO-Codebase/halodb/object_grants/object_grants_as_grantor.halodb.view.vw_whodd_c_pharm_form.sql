-- liquibase formatted sql
-- changeset HALODB:1764246602342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_pharm_form.sql:null:d611e28764be9720bdd4d392ad7527648af07346:create

grant delete on halodb.vw_whodd_c_pharm_form to halo;

grant insert on halodb.vw_whodd_c_pharm_form to halo;

grant select on halodb.vw_whodd_c_pharm_form to halo with grant option;

grant select on halodb.vw_whodd_c_pharm_form to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_pharm_form to halo;

