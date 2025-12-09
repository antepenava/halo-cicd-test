-- liquibase formatted sql
-- changeset HALODB:1764246603726 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_atc_preferred_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_atc_preferred_cd.sql:null:20f5f47e65dbff78eaf32d59e0cb76ea6a611a32:create

grant delete on halodb.vw_whodd_sdg_atc_preferred_cd to halo;

grant insert on halodb.vw_whodd_sdg_atc_preferred_cd to halo;

grant select on halodb.vw_whodd_sdg_atc_preferred_cd to halo;

grant select on halodb.vw_whodd_sdg_atc_preferred_cd to interface_datamart;

grant update on halodb.vw_whodd_sdg_atc_preferred_cd to halo;

