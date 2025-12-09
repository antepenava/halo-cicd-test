-- liquibase formatted sql
-- changeset HALO:1764328977221 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_study.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_study.sql:null:48dbd8ea82e7dce7ad011118f1bc90e42cbc9815:create

create or replace editionable synonym halo.gom_study for halodb.vw_gom_study;

