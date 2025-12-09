-- liquibase formatted sql
-- changeset HALODB:1764246576401 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_message_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_message_queue.sql:null:ed1e152aa324116f5bf732d5bf8b352d47ed308d:create

grant delete on halodb.vw_gom_e2br3_argus_message_queue to halo;

grant insert on halodb.vw_gom_e2br3_argus_message_queue to halo;

grant select on halodb.vw_gom_e2br3_argus_message_queue to halo with grant option;

grant select on halodb.vw_gom_e2br3_argus_message_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_argus_message_queue to halo;

