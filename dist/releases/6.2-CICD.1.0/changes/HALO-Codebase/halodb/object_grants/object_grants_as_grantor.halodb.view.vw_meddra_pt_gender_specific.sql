-- liquibase formatted sql
-- changeset HALODB:1764246591252 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_pt_gender_specific.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_pt_gender_specific.sql:null:370aeb3073940a41cb1a925a0919cf6d561b1407:create

grant delete on halodb.vw_meddra_pt_gender_specific to halo;

grant insert on halodb.vw_meddra_pt_gender_specific to halo;

grant select on halodb.vw_meddra_pt_gender_specific to halo with grant option;

grant select on halodb.vw_meddra_pt_gender_specific to interface_datamart with grant option;

grant update on halodb.vw_meddra_pt_gender_specific to halo;

