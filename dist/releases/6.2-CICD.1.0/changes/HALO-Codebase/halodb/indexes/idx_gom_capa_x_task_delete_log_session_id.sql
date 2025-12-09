-- liquibase formatted sql
-- changeset HALODB:1764329110307 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_delete_log_session_id.sql:null:bfa66596c229487e79d105a918ad0df300da98f9:create

create index halodb.idx_gom_capa_x_task_delete_log_session_id on
    halodb.gom_capa_x_task_delete_log (
        session_id
    );

