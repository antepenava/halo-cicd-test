-- liquibase formatted sql
-- changeset HALO:1764328962296 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_attachment.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_attachment.sql:null:b1d7fb034eb151e178edf2de28057f0af27833ec:create

create or replace editionable synonym halo.gom_attachment for halodb.vw_gom_attachment;

