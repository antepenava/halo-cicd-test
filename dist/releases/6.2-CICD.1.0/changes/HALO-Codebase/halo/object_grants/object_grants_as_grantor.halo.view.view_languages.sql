-- liquibase formatted sql
-- changeset HALO:1764246160615 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.view.view_languages.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.view.view_languages.sql:null:0a96d4f029424c617f6cd02356d5f353308b91be:create

grant select on halo.view_languages to interface_datamart;

