-- liquibase formatted sql
-- changeset HALODB:1764246602404 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_pharma_prod.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_pharma_prod.sql:null:7678c9d254d98c598e5921c68dc134d99f7fecdb:create

grant delete on halodb.vw_whodd_c_pharma_prod to halo;

grant insert on halodb.vw_whodd_c_pharma_prod to halo;

grant select on halodb.vw_whodd_c_pharma_prod to halo with grant option;

grant select on halodb.vw_whodd_c_pharma_prod to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_pharma_prod to halo;

