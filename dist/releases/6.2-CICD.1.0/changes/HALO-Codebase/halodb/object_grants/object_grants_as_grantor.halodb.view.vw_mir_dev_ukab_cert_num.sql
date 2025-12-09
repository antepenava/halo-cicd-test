-- liquibase formatted sql
-- changeset HALODB:1764246593415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_ukab_cert_num.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_ukab_cert_num.sql:null:bb04b792c7ad83016b86b2d9d380517c55e294fb:create

grant delete on halodb.vw_mir_dev_ukab_cert_num to halo;

grant insert on halodb.vw_mir_dev_ukab_cert_num to halo;

grant select on halodb.vw_mir_dev_ukab_cert_num to halo with grant option;

grant select on halodb.vw_mir_dev_ukab_cert_num to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_ukab_cert_num to halo;

