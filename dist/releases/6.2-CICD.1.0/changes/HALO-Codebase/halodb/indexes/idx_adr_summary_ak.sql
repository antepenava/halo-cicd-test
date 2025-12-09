-- liquibase formatted sql
-- changeset HALODB:1764329103603 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_summary_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_summary_ak.sql:null:0724406ecdb870ef04033d0f99cc56d7177d094f:create

create unique index halodb.idx_adr_summary_ak on
    halodb.gom_e2br3_h (
        master_id,
        revision
    );

