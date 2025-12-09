-- liquibase formatted sql
-- changeset HALODB:1764329118071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_last_modified_date.sql:null:1a53ca7b1563393ed32bc195d505e933662d18c2:create

create index halodb.idx_gom_e2br3_c_4_r_last_modified_date on
    halodb.gom_e2br3_c_4_r (
        last_modified_date
    );

