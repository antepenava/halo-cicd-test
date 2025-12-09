-- liquibase formatted sql
-- changeset HALODB:1764246591292 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_pt_gender_specific_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_pt_gender_specific_delete_log.sql:null:434c556d66946445589fd85f97c3d10a092661b2:create

grant delete on halodb.vw_meddra_pt_gender_specific_delete_log to halo;

grant insert on halodb.vw_meddra_pt_gender_specific_delete_log to halo;

grant select on halodb.vw_meddra_pt_gender_specific_delete_log to halo;

grant select on halodb.vw_meddra_pt_gender_specific_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_pt_gender_specific_delete_log to halo;

