-- liquibase formatted sql
-- changeset HALODB:1764246576301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_argus_icsr_message_queue.sql:null:f20408b6a652b333b9041f6be3df23bc533d41a7:create

grant delete on halodb.vw_gom_e2br3_argus_icsr_message_queue to halo;

grant insert on halodb.vw_gom_e2br3_argus_icsr_message_queue to halo;

grant select on halodb.vw_gom_e2br3_argus_icsr_message_queue to halo with grant option;

grant select on halodb.vw_gom_e2br3_argus_icsr_message_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_argus_icsr_message_queue to halo;

