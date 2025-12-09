-- liquibase formatted sql
-- changeset HALODB:1764246593144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_dev_distrib_country.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_dev_distrib_country.sql:null:87aff27aa6c4aa3eac9397cbe9115a11d36fd42e:create

grant delete on halodb.vw_mir_dev_distrib_country to halo;

grant insert on halodb.vw_mir_dev_distrib_country to halo;

grant select on halodb.vw_mir_dev_distrib_country to halo with grant option;

grant select on halodb.vw_mir_dev_distrib_country to interface_datamart with grant option;

grant update on halodb.vw_mir_dev_distrib_country to halo;

