-- liquibase formatted sql
-- changeset HALODB:1764329114038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_si_period_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_si_period_delete_log_entity_id.sql:null:cea10741e42e1b9f8492b23d06f616ba76c127c1:create

create index halodb.idx_gom_dev_si_period_delete_log_entity_id on
    halodb.gom_dev_si_period_delete_log (
        entity_id
    );

