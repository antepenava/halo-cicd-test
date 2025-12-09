-- liquibase formatted sql
-- changeset HALODB:1764329100950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_linked_report_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_linked_report_ak.sql:null:6640a12e5d6dde77d0de4bd5594099a68ce20ca7:create

create index halodb.idx_adr_linked_report_ak on
    halodb.gom_e2br3_c_1_10_r (
        master_id,
        revision
    );

