-- liquibase formatted sql
-- changeset HALODB:1764329109996 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_last_modified_date.sql:null:6e7902cd0ca5ff1b0ae6408d54a9c023df4510a7:create

create index halodb.idx_gom_capa_x_group_last_modified_date on
    halodb.gom_capa_x_group (
        last_modified_date
    );

