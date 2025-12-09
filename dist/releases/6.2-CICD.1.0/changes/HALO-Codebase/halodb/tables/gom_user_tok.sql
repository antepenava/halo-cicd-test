-- liquibase formatted sql
-- changeset HALODB:1764329673815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_user_tok.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_user_tok.sql:null:b9d18ccb5d4b1aef44955cfdcf74e1ab31386d8e:create

create table halodb.gom_user_tok (
    user_login_id   varchar2(255 char),
    tok             varchar2(4000 char),
    token_created   timestamp(6),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_user_tok_id number default ( halo.seq_gom_user_tok_pk.nextval ) not null enable
)
    parallel;

