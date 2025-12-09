-- liquibase formatted sql
-- changeset HALODB:1764329099983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx01_gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx01_gom_user_mfa_otp.sql:null:0b41925768fc6b555b3be7cb6e99bb4f17e1b27d:create

create index halodb.idx01_gom_user_mfa_otp on
    halodb.gom_user_mfa_otp (
        user_login_id
    );

