-- liquibase formatted sql
-- changeset HALODB:1764329142918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_search_configuration_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_search_configuration_delete_log_session_id.sql:null:d47a712eb816ff66f38b627059a3d6e52ec8bdc4:create

create index halodb.idx_gom_search_configuration_delete_log_session_id on
    halodb.gom_search_configuration_delete_log (
        session_id
    );

