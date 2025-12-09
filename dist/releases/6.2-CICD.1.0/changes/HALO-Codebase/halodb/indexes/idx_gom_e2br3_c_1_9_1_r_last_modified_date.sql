-- liquibase formatted sql
-- changeset HALODB:1764329117311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_last_modified_date.sql:null:a2f53f112b11c044cb67cdeca5e5b805098c8f09:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_last_modified_date on
    halodb.gom_e2br3_c_1_9_1_r (
        last_modified_date
    );

