-- liquibase formatted sql
-- changeset HALODB:1764329114102 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_si_period_delete_log_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_si_period_delete_log_pk.sql:null:5d616be357e72184cf9f9d691ea7488b69c71a3c:create

create index halodb.idx_gom_dev_si_period_delete_log_pk on
    halodb.gom_dev_si_period_delete_log (
        gom_dev_si_period_id
    );

