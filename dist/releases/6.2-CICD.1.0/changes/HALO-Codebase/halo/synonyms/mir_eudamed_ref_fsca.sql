-- liquibase formatted sql
-- changeset HALO:1764328989927 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_eudamed_ref_fsca.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_eudamed_ref_fsca.sql:null:a18f4e5cf06746b66e9f327827d60a8985a502d0:create

create or replace editionable synonym halo.mir_eudamed_ref_fsca for halodb.vw_mir_eudamed_ref_fsca;

