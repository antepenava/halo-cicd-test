-- liquibase formatted sql
-- changeset HALODB:1764325000416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20_fda_19_r.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2bfda_b_4_k_20_fda_19_r.sql:null:2a8e52e522bc082153c6cb872e9f655f29872730:create

grant delete on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to halo;

grant insert on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to halo;

grant select on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to halo with grant option;

grant select on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to interface_datamart with grant option;

-- grant select on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to utplsql3;

grant update on halodb.vw_gom_e2bfda_b_4_k_20_fda_19_r to halo;

