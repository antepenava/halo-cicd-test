-- liquibase formatted sql
-- changeset HALODB:1764329139372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rca_capa_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rca_capa_delete_log_session_id.sql:null:697fb20491c2ea6d0e2806c4d62278650c45f3c1:create

create index halodb.idx_gom_rca_capa_delete_log_session_id on
    halodb.gom_rca_capa_delete_log (
        session_id
    );

