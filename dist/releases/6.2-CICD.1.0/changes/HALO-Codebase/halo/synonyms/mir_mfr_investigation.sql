-- liquibase formatted sql
-- changeset HALO:1764328990856 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_investigation.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_investigation.sql:null:7b371b0cac51f15b833acc47edccf7d77fa657e8:create

create or replace editionable synonym halo.mir_mfr_investigation for halodb.vw_mir_mfr_investigation;

