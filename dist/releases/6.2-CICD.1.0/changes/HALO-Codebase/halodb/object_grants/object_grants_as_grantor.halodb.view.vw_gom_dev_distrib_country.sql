-- liquibase formatted sql
-- changeset HALODB:1764246575394 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_distrib_country.sql:null:ebef0fbf0962a0eda80efbda856df8944525cf1b:create

grant delete on halodb.vw_gom_dev_distrib_country to halo;

grant insert on halodb.vw_gom_dev_distrib_country to halo;

grant select on halodb.vw_gom_dev_distrib_country to halo with grant option;

grant select on halodb.vw_gom_dev_distrib_country to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_distrib_country to halo;

