-- liquibase formatted sql
-- changeset HALODB:1764329109873 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_delete_log_session_id.sql:null:2fb427adb30b0df099e91f4555bf35b0215659f4:create

create index halodb.idx_gom_capa_x_group_delete_log_session_id on
    halodb.gom_capa_x_group_delete_log (
        session_id
    );

