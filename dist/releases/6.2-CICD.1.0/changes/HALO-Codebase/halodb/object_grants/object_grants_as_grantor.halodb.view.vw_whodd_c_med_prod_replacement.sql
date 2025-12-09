-- liquibase formatted sql
-- changeset HALODB:1764246602243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod_replacement.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod_replacement.sql:null:f4ef5b90ff5e2e719eed6f640cb004c11fedbace:create

grant select on halodb.vw_whodd_c_med_prod_replacement to halo;

grant select on halodb.vw_whodd_c_med_prod_replacement to interface_datamart;

