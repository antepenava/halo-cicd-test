-- liquibase formatted sql
-- changeset HALODB:1764329114510 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_similar_incidents_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_similar_incidents_delete_log_pk.sql:null:ef95001db74818a9f6f23ccc29ab688bee252b4b:create

create index halodb.idx_gom_dev_similar_incidents_delete_log_pk on
    halodb.gom_dev_similar_incidents_delete_log (
        gom_dev_similar_incidents_id
    );

