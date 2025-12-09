-- liquibase formatted sql
-- changeset HALODB:1764246592560 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_to_icd_load_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_to_icd_load_delete_log.sql:null:d8e4b110377f7f8dbd5e334a77137babae541bc7:create

grant delete on halodb.vw_meddra_to_icd_load_delete_log to halo;

grant insert on halodb.vw_meddra_to_icd_load_delete_log to halo;

grant select on halodb.vw_meddra_to_icd_load_delete_log to halo;

grant select on halodb.vw_meddra_to_icd_load_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_to_icd_load_delete_log to halo;

