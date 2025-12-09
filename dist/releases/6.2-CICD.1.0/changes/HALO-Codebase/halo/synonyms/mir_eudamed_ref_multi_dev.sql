-- liquibase formatted sql
-- changeset HALO:1764328990070 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_eudamed_ref_multi_dev.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_eudamed_ref_multi_dev.sql:null:5e8e34bc3717342ba03798785aeeed47bfb53595:create

create or replace editionable synonym halo.mir_eudamed_ref_multi_dev for halodb.vw_mir_eudamed_ref_multi_dev;

