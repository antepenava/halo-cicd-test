-- liquibase formatted sql
-- changeset HALODB:1764246573468 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_ct_x_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_ct_x_term_delete_log.sql:null:456bc74674a072edc7f57bb0e5bcf2841cb68a6c:create

grant delete on halodb.vw_gmdn_ct_x_term_delete_log to halo;

grant insert on halodb.vw_gmdn_ct_x_term_delete_log to halo;

grant select on halodb.vw_gmdn_ct_x_term_delete_log to halo with grant option;

grant select on halodb.vw_gmdn_ct_x_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gmdn_ct_x_term_delete_log to halo;

