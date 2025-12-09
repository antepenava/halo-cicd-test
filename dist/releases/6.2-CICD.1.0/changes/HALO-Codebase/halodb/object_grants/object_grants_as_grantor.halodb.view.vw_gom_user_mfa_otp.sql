-- liquibase formatted sql
-- changeset HALODB:1764246584196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_mfa_otp.sql:null:a2286a6dad899a55b9006862e54a890993c660e4:create

grant delete on halodb.vw_gom_user_mfa_otp to halo;

grant insert on halodb.vw_gom_user_mfa_otp to halo;

grant select on halodb.vw_gom_user_mfa_otp to halo with grant option;

grant select on halodb.vw_gom_user_mfa_otp to interface_datamart with grant option;

grant update on halodb.vw_gom_user_mfa_otp to halo;

