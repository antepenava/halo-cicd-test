-- liquibase formatted sql
-- changeset HALODB:1764325006282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_linked_records.sql:null:ca6b95c5861e05a0dd8ddf48a5de95daed437bf9:create

grant delete on halodb.vw_gom_process_master_linked_records to halo;

grant insert on halodb.vw_gom_process_master_linked_records to halo;

grant select on halodb.vw_gom_process_master_linked_records to halo with grant option;

grant select on halodb.vw_gom_process_master_linked_records to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_master_linked_records to utplsql3;

grant update on halodb.vw_gom_process_master_linked_records to halo;

