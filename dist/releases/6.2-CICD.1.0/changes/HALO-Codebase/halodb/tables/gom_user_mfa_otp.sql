-- liquibase formatted sql
-- changeset HALODB:1764329673589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_mfa_otp.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_mfa_otp.sql:null:3928ab4f35a0ccaab96e76e99d0f1abd25170a5d:create

create table halodb.gom_user_mfa_otp (
    user_login_id       varchar2(255 char),
    otp                 number(6, 0),
    otp_generated       timestamp(6) default systimestamp,
    otp_used            number(1, 0) default 0,
    otp_expired         number(1, 0) default 0,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_user_mfa_otp_id number default ( halo.seq_gom_user_mfa_otp_pk.nextval ) not null enable
)
    parallel;

