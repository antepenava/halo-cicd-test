-- liquibase formatted sql
-- changeset HALODB:1764329103460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_study_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_study_ak.sql:null:6e68a7f23eb8997d5308385cc46c0e301ed251b9:create

create index halodb.idx_adr_study_ak on
    halodb.gom_e2br3_c_5_1_r (
        master_id,
        revision
    );

