-- liquibase formatted sql
-- changeset HALO:1764328991327 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_nca_ref_fsca.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_nca_ref_fsca.sql:null:ef177fa8290626de8e7205c4323e55664f4ee806:create

create or replace editionable synonym halo.mir_nca_ref_fsca for halodb.vw_mir_nca_ref_fsca;

