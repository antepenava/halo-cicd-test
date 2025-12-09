-- liquibase formatted sql
-- changeset HALODB:1764329908332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_user_tok.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_user_tok.sql:null:d14cd002b75fad88611e0a81da1ca945afba77c6:create

create or replace force editionable view halodb.vw_gom_user_tok (
    gom_user_tok_id,
    user_login_id,
    tok,
    token_created,
    entity_id
) as
    select
        src.gom_user_tok_id,
        src.user_login_id,
        src.tok,
        src.token_created,
        src.entity_id
    from
        halodb.gom_user_tok src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

