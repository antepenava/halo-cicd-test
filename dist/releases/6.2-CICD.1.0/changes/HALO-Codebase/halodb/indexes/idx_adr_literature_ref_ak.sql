-- liquibase formatted sql
-- changeset HALODB:1764329101013 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_literature_ref_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_literature_ref_ak.sql:null:a2dc226db479032bea09ba15a4ee97f3dd5db283:create

create index halodb.idx_adr_literature_ref_ak on
    halodb.gom_e2br3_c_4_r (
        master_id,
        revision
    );

