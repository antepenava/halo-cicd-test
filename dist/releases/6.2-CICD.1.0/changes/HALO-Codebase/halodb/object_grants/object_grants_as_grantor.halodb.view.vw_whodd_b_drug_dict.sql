-- liquibase formatted sql
-- changeset HALODB:1764246601232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_drug_dict.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_drug_dict.sql:null:923afb36f5a86c7a94c9eaeaeb7daadbc3b4b9dd:create

grant delete on halodb.vw_whodd_b_drug_dict to halo;

grant insert on halodb.vw_whodd_b_drug_dict to halo;

grant select on halodb.vw_whodd_b_drug_dict to halo with grant option;

grant select on halodb.vw_whodd_b_drug_dict to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_drug_dict to halo;

