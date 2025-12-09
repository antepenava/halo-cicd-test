-- liquibase formatted sql
-- changeset HALODB:1764246603845 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_sdg_content_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_sdg_content_cd.sql:null:9051bc855b40e21d59b90c311156645bef44069e:create

grant delete on halodb.vw_whodd_sdg_content_cd to halo;

grant insert on halodb.vw_whodd_sdg_content_cd to halo;

grant select on halodb.vw_whodd_sdg_content_cd to halo;

grant select on halodb.vw_whodd_sdg_content_cd to interface_datamart;

grant update on halodb.vw_whodd_sdg_content_cd to halo;

