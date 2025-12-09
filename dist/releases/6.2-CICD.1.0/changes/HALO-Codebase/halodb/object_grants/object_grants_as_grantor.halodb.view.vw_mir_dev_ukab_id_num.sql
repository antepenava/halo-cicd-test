-- liquibase formatted sql
-- changeset HALODB:1764246593511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_ukab_id_num.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_ukab_id_num.sql:null:deb9d4348942b4276525e10f5623e749c52eaa71:create

grant delete on halodb.vw_mir_dev_ukab_id_num to halo;

grant insert on halodb.vw_mir_dev_ukab_id_num to halo;

grant select on halodb.vw_mir_dev_ukab_id_num to halo with grant option;

grant select on halodb.vw_mir_dev_ukab_id_num to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_ukab_id_num to halo;

