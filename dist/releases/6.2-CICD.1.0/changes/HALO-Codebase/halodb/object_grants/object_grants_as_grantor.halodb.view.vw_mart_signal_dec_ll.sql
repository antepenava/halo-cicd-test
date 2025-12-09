-- liquibase formatted sql
-- changeset HALODB:1764246590168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_signal_dec_ll.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_signal_dec_ll.sql:null:4da93732731a78980cd3fc6e038016d82d10223f:create

grant delete on halodb.vw_mart_signal_dec_ll to halo;

grant insert on halodb.vw_mart_signal_dec_ll to halo;

grant select on halodb.vw_mart_signal_dec_ll to halo with grant option;

grant select on halodb.vw_mart_signal_dec_ll to interface_datamart with grant option;

grant update on halodb.vw_mart_signal_dec_ll to halo;

