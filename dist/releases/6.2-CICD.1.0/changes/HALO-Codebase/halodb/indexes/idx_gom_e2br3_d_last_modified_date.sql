-- liquibase formatted sql
-- changeset HALODB:1764329122643 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_last_modified_date.sql:null:92e3494c4049e006b9011e54731dd1929541fd05:create

create index halodb.idx_gom_e2br3_d_last_modified_date on
    halodb.gom_e2br3_d (
        last_modified_date
    );

