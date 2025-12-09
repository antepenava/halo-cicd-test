-- liquibase formatted sql
-- changeset HALODB:1764246576258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_ack_imp_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_ack_imp_queue.sql:null:0cefc751615e11eb96c416d111d12fb7eac53750:create

grant delete on halodb.vw_gom_e2br3_ack_imp_queue to halo;

grant insert on halodb.vw_gom_e2br3_ack_imp_queue to halo;

grant select on halodb.vw_gom_e2br3_ack_imp_queue to halo with grant option;

grant select on halodb.vw_gom_e2br3_ack_imp_queue to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_ack_imp_queue to halo;

