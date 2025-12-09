-- liquibase formatted sql
-- changeset HALODB:1764329287086 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\mart_dataquery_dec_ll_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/mart_dataquery_dec_ll_idx1.sql:null:92e899302feadfebf2ac93628703c619a701ef44:create

create index halodb.mart_dataquery_dec_ll_idx1 on
    halodb.mart_dataquery_dec_ll (
        run_master_id,
        run_revision
    );

