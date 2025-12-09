-- liquibase formatted sql
-- changeset HALODB:1764246600685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_term_level_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_term_level_x_collection_delete_log.sql:null:c62db2afcc2d362dc58ce0134d81978a93cb760c:create

grant delete on halodb.vw_term_level_x_collection_delete_log to halo;

grant insert on halodb.vw_term_level_x_collection_delete_log to halo;

grant select on halodb.vw_term_level_x_collection_delete_log to halo with grant option;

grant select on halodb.vw_term_level_x_collection_delete_log to interface_datamart with grant option;

grant update on halodb.vw_term_level_x_collection_delete_log to halo;

