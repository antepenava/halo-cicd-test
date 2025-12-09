-- liquibase formatted sql
-- changeset HALODB:1764329110440 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_task_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_task_last_modified_date.sql:null:6218e32553b0dae9ed817bc7aa36979d5bdcd38a:create

create index halodb.idx_gom_capa_x_task_last_modified_date on
    halodb.gom_capa_x_task (
        last_modified_date
    );

