-- liquibase formatted sql
-- changeset HALODB:1764329141156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_delete_log_session_id.sql:null:71ba0d69729869d2cc8eca865450ad84bfccea8c:create

create index halodb.idx_gom_rmd_x_territory_delete_log_session_id on
    halodb.gom_rmd_x_territory_delete_log (
        session_id
    );

