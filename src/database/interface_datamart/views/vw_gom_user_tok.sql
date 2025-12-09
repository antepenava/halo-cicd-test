create or replace force editionable view interface_datamart.vw_gom_user_tok (
    gom_user_tok_id,
    user_login_id,
    tok,
    token_created,
    source_rowid
) as
    select
        src.gom_user_tok_id,
        src.user_login_id,
        src.tok,
        src.token_created,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_tok src;


-- sqlcl_snapshot {"hash":"dd6b71ded65cd83280eb93d3c0075ce490794a71","type":"VIEW","name":"VW_GOM_USER_TOK","schemaName":"INTERFACE_DATAMART","sxml":""}