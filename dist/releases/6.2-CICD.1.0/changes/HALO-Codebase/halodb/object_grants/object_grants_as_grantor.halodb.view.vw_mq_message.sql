-- liquibase formatted sql
-- changeset HALODB:1764246599238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mq_message.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mq_message.sql:null:822e4735ec9e21aeea9ff5e5bc537b6a1a965766:create

grant delete on halodb.vw_mq_message to halo;

grant insert on halodb.vw_mq_message to halo;

grant select on halodb.vw_mq_message to halo with grant option;

grant select on halodb.vw_mq_message to interface_datamart with grant option;

grant update on halodb.vw_mq_message to halo;

