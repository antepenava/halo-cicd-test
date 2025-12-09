-- liquibase formatted sql
-- changeset HALODB:1764329145688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_delete_log_session_id.sql:null:e978178385cc6310288b10581cc5d0a7bcdddc15:create

create index halodb.idx_gom_user_widgets_delete_log_session_id on
    halodb.gom_user_widgets_delete_log (
        session_id
    );

