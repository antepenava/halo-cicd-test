-- liquibase formatted sql
-- changeset HALODB:1764325000329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20.sql:null:e9d1243fe9824bc2a1c589970c3da64b35977cd8:create

grant delete on halodb.vw_gom_e2bfda_b_4_k_20 to halo;

grant insert on halodb.vw_gom_e2bfda_b_4_k_20 to halo;

grant select on halodb.vw_gom_e2bfda_b_4_k_20 to halo with grant option;

grant select on halodb.vw_gom_e2bfda_b_4_k_20 to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2bfda_b_4_k_20 to utplsql3;

grant update on halodb.vw_gom_e2bfda_b_4_k_20 to halo;

