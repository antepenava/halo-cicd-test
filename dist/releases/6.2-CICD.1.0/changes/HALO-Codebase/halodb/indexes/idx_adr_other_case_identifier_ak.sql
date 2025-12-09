-- liquibase formatted sql
-- changeset HALODB:1764329101078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_other_case_identifier_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_other_case_identifier_ak.sql:null:8632ab34458d897e771f01379cd36dc02dad9f64:create

create index halodb.idx_adr_other_case_identifier_ak on
    halodb.gom_e2br3_c_1_9_1_r (
        master_id,
        revision
    );

