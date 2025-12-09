-- liquibase formatted sql
-- changeset HALODB:1764246573601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_term_delete_log.sql:null:dd16350cfbef8e12243d4778ceeb5ec1e24f6882:create

grant delete on halodb.vw_gmdn_term_delete_log to halo;

grant insert on halodb.vw_gmdn_term_delete_log to halo;

grant select on halodb.vw_gmdn_term_delete_log to halo with grant option;

grant select on halodb.vw_gmdn_term_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gmdn_term_delete_log to halo;

