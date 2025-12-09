-- liquibase formatted sql
-- changeset HALO:1764328992775 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_similar_incidents.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_similar_incidents.sql:null:54c9d9b76615f393a98ca1668032a8f90f845c30:create

create or replace editionable synonym halo.mir_similar_incidents for halodb.vw_mir_similar_incidents;

