-- liquibase formatted sql
-- changeset HALODB:1764246575603 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_nb_num.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_nb_num.sql:null:8c7c2fa21c793f468e32d9ee8e7495fcd8804f8a:create

grant delete on halodb.vw_gom_dev_nb_num to halo;

grant insert on halodb.vw_gom_dev_nb_num to halo;

grant select on halodb.vw_gom_dev_nb_num to halo with grant option;

grant select on halodb.vw_gom_dev_nb_num to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_nb_num to halo;

