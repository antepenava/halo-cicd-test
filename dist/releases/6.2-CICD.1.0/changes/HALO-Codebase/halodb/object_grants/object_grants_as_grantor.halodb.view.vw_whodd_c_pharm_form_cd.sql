-- liquibase formatted sql
-- changeset HALODB:1764246602371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_pharm_form_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_pharm_form_cd.sql:null:ea2738b0c468bcd015088ddbeaaac03c808b7670:create

grant delete on halodb.vw_whodd_c_pharm_form_cd to halo;

grant insert on halodb.vw_whodd_c_pharm_form_cd to halo;

grant select on halodb.vw_whodd_c_pharm_form_cd to halo;

grant select on halodb.vw_whodd_c_pharm_form_cd to interface_datamart;

grant update on halodb.vw_whodd_c_pharm_form_cd to halo;

