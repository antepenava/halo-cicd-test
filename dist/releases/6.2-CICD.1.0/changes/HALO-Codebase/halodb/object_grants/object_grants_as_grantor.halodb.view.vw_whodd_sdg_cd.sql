-- liquibase formatted sql
-- changeset HALODB:1764246603769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_cd.sql:null:1ad24b0d893babdbfd57901f47b2190039ba4af2:create

grant delete on halodb.vw_whodd_sdg_cd to halo;

grant insert on halodb.vw_whodd_sdg_cd to halo;

grant select on halodb.vw_whodd_sdg_cd to halo;

grant select on halodb.vw_whodd_sdg_cd to interface_datamart;

grant update on halodb.vw_whodd_sdg_cd to halo;

