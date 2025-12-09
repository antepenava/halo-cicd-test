-- liquibase formatted sql
-- changeset HALODB:1764246602435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_pharma_prod_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_pharma_prod_cd.sql:null:cc24e5dd87a04a9c0c581f3f5ab0c382fd3a8427:create

grant delete on halodb.vw_whodd_c_pharma_prod_cd to halo;

grant insert on halodb.vw_whodd_c_pharma_prod_cd to halo;

grant select on halodb.vw_whodd_c_pharma_prod_cd to halo;

grant select on halodb.vw_whodd_c_pharma_prod_cd to interface_datamart;

grant update on halodb.vw_whodd_c_pharma_prod_cd to halo;

