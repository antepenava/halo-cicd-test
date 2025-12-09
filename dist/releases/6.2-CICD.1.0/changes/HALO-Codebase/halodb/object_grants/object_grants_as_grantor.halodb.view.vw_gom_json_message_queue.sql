-- liquibase formatted sql
-- changeset HALODB:1764246580029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_json_message_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_json_message_queue.sql:null:75c478f499dfc54dedc4f06ba45f1d1bda6feeaf:create

grant delete on halodb.vw_gom_json_message_queue to halo;

grant insert on halodb.vw_gom_json_message_queue to halo;

grant select on halodb.vw_gom_json_message_queue to halo with grant option;

grant select on halodb.vw_gom_json_message_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_json_message_queue to halo;

