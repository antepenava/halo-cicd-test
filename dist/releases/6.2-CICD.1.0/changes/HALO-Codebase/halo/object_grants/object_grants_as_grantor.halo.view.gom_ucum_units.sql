-- liquibase formatted sql
-- changeset HALO:1764246160529 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.gom_ucum_units.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.gom_ucum_units.sql:null:a51fd16d204ed2193efe2bf8c7bcef612496d11c:create

grant select on halo.gom_ucum_units to interface_datamart;

