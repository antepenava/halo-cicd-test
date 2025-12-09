-- liquibase formatted sql
-- changeset HALO:1764328991001 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_ref_fsca.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_ref_fsca.sql:null:a96c92e6ece0c98a090cc1e838fc8887734ef96e:create

create or replace editionable synonym halo.mir_mfr_ref_fsca for halodb.vw_mir_mfr_ref_fsca;

