-- liquibase formatted sql
-- changeset HALODB:1764246587893 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_mdr.sql:null:8b062369041bcc751c7fee5a3523b37a57ae8ba9:create

grant delete on halodb.vw_lk_mir_device_class_mdr to halo;

grant insert on halodb.vw_lk_mir_device_class_mdr to halo;

grant select on halodb.vw_lk_mir_device_class_mdr to halo with grant option;

grant select on halodb.vw_lk_mir_device_class_mdr to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_class_mdr to halo;

