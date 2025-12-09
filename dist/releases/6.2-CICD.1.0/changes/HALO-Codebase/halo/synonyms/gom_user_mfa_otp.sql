-- liquibase formatted sql
-- changeset HALO:1764328978254 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_mfa_otp.sql:null:6cffaff2bf34bd0c23ec4001c74a03ce0c24dbce:create

create or replace editionable synonym halo.gom_user_mfa_otp for halodb.vw_gom_user_mfa_otp;

