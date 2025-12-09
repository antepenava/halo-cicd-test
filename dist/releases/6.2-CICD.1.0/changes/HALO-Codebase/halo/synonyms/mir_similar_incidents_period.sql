-- liquibase formatted sql
-- changeset HALO:1764328992984 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_similar_incidents_period.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_similar_incidents_period.sql:null:479b0cb821d2fac562497a17b5862d336e1b9f1d:create

create or replace editionable synonym halo.mir_similar_incidents_period for halodb.vw_mir_similar_incidents_period;

