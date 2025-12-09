-- liquibase formatted sql
-- changeset HALODB:1764246590310 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_signal_topic_trend.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_signal_topic_trend.sql:null:4463e95bd193bfbaf08b463a625f35519729745f:create

grant delete on halodb.vw_mart_signal_topic_trend to halo;

grant insert on halodb.vw_mart_signal_topic_trend to halo;

grant select on halodb.vw_mart_signal_topic_trend to halo with grant option;

grant select on halodb.vw_mart_signal_topic_trend to interface_datamart with grant option;

grant update on halodb.vw_mart_signal_topic_trend to halo;

