-- liquibase formatted sql
-- changeset HALODB:1764246603937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_scope_lx_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_scope_lx_cd.sql:null:3160f171febce0dac7dcef8ae846c148db096b59:create

grant delete on halodb.vw_whodd_sdg_scope_lx_cd to halo;

grant insert on halodb.vw_whodd_sdg_scope_lx_cd to halo;

grant select on halodb.vw_whodd_sdg_scope_lx_cd to halo;

grant select on halodb.vw_whodd_sdg_scope_lx_cd to interface_datamart;

grant update on halodb.vw_whodd_sdg_scope_lx_cd to halo;

