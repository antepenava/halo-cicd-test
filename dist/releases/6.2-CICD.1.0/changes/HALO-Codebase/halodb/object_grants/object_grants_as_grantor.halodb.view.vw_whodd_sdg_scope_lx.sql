-- liquibase formatted sql
-- changeset HALODB:1764246603895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_scope_lx.sql:null:f29ded30f03ed82d0c03ffdb22de96786d1c1e32:create

grant delete on halodb.vw_whodd_sdg_scope_lx to halo;

grant insert on halodb.vw_whodd_sdg_scope_lx to halo;

grant select on halodb.vw_whodd_sdg_scope_lx to halo with grant option;

grant select on halodb.vw_whodd_sdg_scope_lx to interface_datamart with grant option;

grant update on halodb.vw_whodd_sdg_scope_lx to halo;

