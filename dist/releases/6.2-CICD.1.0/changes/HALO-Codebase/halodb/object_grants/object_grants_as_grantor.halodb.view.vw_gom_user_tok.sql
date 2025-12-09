-- liquibase formatted sql
-- changeset HALODB:1764246584285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_tok.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_tok.sql:null:b02c499249f3a33fbb25fc626d812165457cf437:create

grant delete on halodb.vw_gom_user_tok to halo;

grant insert on halodb.vw_gom_user_tok to halo;

grant select on halodb.vw_gom_user_tok to halo with grant option;

grant select on halodb.vw_gom_user_tok to interface_datamart with grant option;

grant update on halodb.vw_gom_user_tok to halo;

