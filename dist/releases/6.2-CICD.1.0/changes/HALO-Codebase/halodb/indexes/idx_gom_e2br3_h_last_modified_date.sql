-- liquibase formatted sql
-- changeset HALODB:1764329128513 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_last_modified_date.sql:null:7e2b0f247c909244e76291f76fbc554c89aa3d7d:create

create index halodb.idx_gom_e2br3_h_last_modified_date on
    halodb.gom_e2br3_h (
        last_modified_date
    );

