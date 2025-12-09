-- liquibase formatted sql
-- changeset HALODB:1764246580912 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_master_metadata_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_master_metadata_delete_log.sql:null:995cdf72a6268384705cfda68b6bd81ddb489199:create

grant delete on halodb.vw_gom_master_metadata_delete_log to halo;

grant insert on halodb.vw_gom_master_metadata_delete_log to halo;

grant select on halodb.vw_gom_master_metadata_delete_log to halo with grant option;

grant select on halodb.vw_gom_master_metadata_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_master_metadata_delete_log to halo;

