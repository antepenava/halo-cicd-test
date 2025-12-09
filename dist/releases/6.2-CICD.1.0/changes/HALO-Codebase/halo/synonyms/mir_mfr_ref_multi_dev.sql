-- liquibase formatted sql
-- changeset HALO:1764328991158 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_ref_multi_dev.sql:null:aee946eee92e62f1b782662fced90250cf4338b1:create

create or replace editionable synonym halo.mir_mfr_ref_multi_dev for halodb.vw_mir_mfr_ref_multi_dev;

