-- liquibase formatted sql
-- changeset HALODB:1764329237076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_delete_log_session_id.sql:null:79b1de2aef389b41a88750ebe687dd30d7c90366:create

create index halodb.idx_mpd_sp_ing_delete_log_session_id on
    halodb.mpd_sp_ing_delete_log (
        session_id
    );

