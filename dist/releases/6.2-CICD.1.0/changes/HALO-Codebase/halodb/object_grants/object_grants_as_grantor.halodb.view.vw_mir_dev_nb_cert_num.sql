-- liquibase formatted sql
-- changeset HALODB:1764246593234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_nb_cert_num.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_nb_cert_num.sql:null:450923d0cb2c288dd470e6cd5d0f343b638ddbf6:create

grant delete on halodb.vw_mir_dev_nb_cert_num to halo;

grant insert on halodb.vw_mir_dev_nb_cert_num to halo;

grant select on halodb.vw_mir_dev_nb_cert_num to halo with grant option;

grant select on halodb.vw_mir_dev_nb_cert_num to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_nb_cert_num to halo;

