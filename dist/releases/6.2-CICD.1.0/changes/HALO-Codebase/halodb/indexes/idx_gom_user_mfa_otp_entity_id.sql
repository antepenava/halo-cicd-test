-- liquibase formatted sql
-- changeset HALODB:1764329144865 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_mfa_otp_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_mfa_otp_entity_id.sql:null:d92d60f75b0653e7788076688ff16eee6b689336:create

create index halodb.idx_gom_user_mfa_otp_entity_id on
    halodb.gom_user_mfa_otp (
        entity_id
    );

