-- liquibase formatted sql
-- changeset HALODB:1764329138549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_x_territory_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_x_territory_last_modified_date.sql:null:5ea91fa939605f3c9ed94be42c6716ed68482ac5:create

create index halodb.idx_gom_process_master_x_territory_last_modified_date on
    halodb.gom_process_master_x_territory (
        last_modified_date
    );

