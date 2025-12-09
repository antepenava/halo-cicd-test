-- liquibase formatted sql
-- changeset HALO:1764328990210 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_fsca.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_fsca.sql:null:478c7a6c2037947447f023076ac5ef5ea9c11ef4:create

create or replace editionable synonym halo.mir_fsca for halodb.vw_mir_fsca;

