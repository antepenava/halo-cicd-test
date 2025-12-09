-- liquibase formatted sql
-- changeset RDSADMIN:1764329998426 stripComments:false  logicalFilePath:HALO-Codebase\rdsadmin\object_grants\object_grants_as_grantor.rdsadmin.package_spec.rdsadmin_util.sql
-- sqlcl_snapshot src/database/rdsadmin/object_grants/object_grants_as_grantor.rdsadmin.package_spec.rdsadmin_util.sql:null:5ea3acbe9fdc19d7ae3166f3ac6af748c1f80990:create

grant execute on rdsadmin.rdsadmin_util to halo;

grant execute on rdsadmin.rdsadmin_util to halodb;

