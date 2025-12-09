-- liquibase formatted sql
-- changeset HALODB:1764246601270 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_drug_dict_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_drug_dict_cd.sql:null:450af5ae383f702c3d28f442fd452391db3e8e64:create

grant delete on halodb.vw_whodd_b_drug_dict_cd to halo;

grant insert on halodb.vw_whodd_b_drug_dict_cd to halo;

grant select on halodb.vw_whodd_b_drug_dict_cd to halo;

grant select on halodb.vw_whodd_b_drug_dict_cd to interface_datamart;

grant update on halodb.vw_whodd_b_drug_dict_cd to halo;

